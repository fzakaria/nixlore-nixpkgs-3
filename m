From: "nim65s" <nim65s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] eigen_5: enable strictDeps, structuredAttrs, clean doc; eigen{,_5}: add *ConfigModules and tests
Date: Wed, 30 Dec 2026 22:22:51 +0000
Message-ID: <608758.rc5103675983@nixpkgs.nixlore.dev>
In-Reply-To: <608758.rc5085018576@nixpkgs.nixlore.dev>
References: <608758@nixpkgs.nixlore.dev> <608758.rc5085018576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608758#discussion_r5103675983
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ei/eigen_5/package.nix b/pkgs/by-name/ei/eigen_5/package.nix
> @@ -58,10 +63,27 @@ stdenv.mkDerivation (finalAttrs: {
>      cmake --build . -t install-doc
>    '';
>  
> +  preFixup = lib.optionalString withDoc ''
> +    # Remove ~100MB worth of junk
> +    rm -rf $doc/share/doc/Eigen3/{examples,snippets,special_examples,}/CMakeFiles

I believe the examples are here to generate documentation, so once documentation is generated they seem useless. so yes we can remove .cpp & .out too, but I don't think we can save on their compliation

eg.

`Eigen/src/Core/Block.h`:
```cpp
/** \class Block
 * \ingroup Core_Module
…
 * Here is an example illustrating the dynamic case:
 * \include class_Block.cpp
 * Output: \verbinclude class_Block.out
 ```
`examples/class_Block.cpp`:
```cpp
#include <Eigen/Core>
#include <iostream>

template <typename Derived>
Eigen::Block<Derived> topLeftCorner(Eigen::MatrixBase<Derived>& m, int rows, int cols) {
  return Eigen::Block<Derived>(m.derived(), 0, 0, rows, cols);
}

template <typename Derived>
const Eigen::Block<const Derived> topLeftCorner(const Eigen::MatrixBase<Derived>& m, int rows, int cols) {
  return Eigen::Block<const Derived>(m.derived(), 0, 0, rows, cols);
}

int main(int, char**) {
  Eigen::Matrix4d m = Eigen::Matrix4d::Identity();
  std::cout << topLeftCorner(4 * m, 2, 3) << std::endl;  // calls the const version
  topLeftCorner(m, 2, 3) *= 5;                           // calls the non-const version
  std::cout << "Now the matrix m is:" << std::endl << m << std::endl;
  return 0;
}
```
`examples/class_Block.out`:
```
4 0 0
0 4 0
Now the matrix m is:
5 0 0 0
0 5 0 0
0 0 1 0
0 0 0 1
```
`html/classEigen_1_1Block.html`:
```html
<p>Here is an example illustrating the dynamic case: </p><div class="fragment"><div class="line"><span class="preprocessor">#include &lt;Eigen/Core&gt;</span></div>
<div class="line"><span class="preprocessor">#include &lt;iostream&gt;</span></div>
<div class="line"> </div>
<div class="line"><span class="keyword">template</span> &lt;<span class="keyword">typename</span> Derived&gt;</div>
<div class="line"><a class="code hl_class" href="classEigen_1_1Block.html">Eigen::Block&lt;Derived&gt;</a> topLeftCorner(<a class="code hl_class" href="classEigen_1_1MatrixBase.html">Eigen::MatrixBase&lt;Derived&gt;</a>&amp; m, <span class="keywordtype">int</span> rows, <span class="keywordtype">int</span> cols) {</div>
<div class="line">  <span class="keywordflow">return</span> <a class="code hl_class" href="classEigen_1_1Block.html">Eigen::Block&lt;Derived&gt;</a>(m.<a class="code hl_function" href="classEigen_1_1DenseCoeffsBase_3_01Derived_00_01DirectWriteAccessors_01_4.html#a305528525395e6ec3610840723732ff1">derived</a>(), 0, 0, rows, cols);</div>
<div class="line">}</div>
<div class="line"> </div>
<div class="line"><span class="keyword">template</span> &lt;<span class="keyword">typename</span> Derived&gt;</div>
<div class="line"><span class="keyword">const</span> <a class="code hl_class" href="classEigen_1_1Block.html">Eigen::Block&lt;const Derived&gt;</a> topLeftCorner(<span class="keyword">const</span> <a class="code hl_class" href="classEigen_1_1MatrixBase.html">Eigen::MatrixBase&lt;Derived&gt;</a>&amp; m, <span class="keywordtype">int</span> rows, <span class="keywordtype">int</span> cols) {</div>
<div class="line">  <span class="keywordflow">return</span> <a class="code hl_class" href="classEigen_1_1Block.html">Eigen::Block&lt;const Derived&gt;</a>(m.<a class="code hl_function" href="classEigen_1_1DenseCoeffsBase_3_01Derived_00_01DirectWriteAccessors_01_4.html#a305528525395e6ec3610840723732ff1">derived</a>(), 0, 0, rows, cols);</div>
<div class="line">}</div>
<div class="line"> </div>
<div class="line"><span class="keywordtype">int</span> main(<span class="keywordtype">int</span>, <span class="keywordtype">char</span>**) {</div>
<div class="line">  <a class="code hl_typedef" href="group__matrixtypedefs.html#gac7aff16c198a3ac6e712ebbff4f353cc">Eigen::Matrix4d</a> m = Eigen::Matrix4d::Identity();</div>
<div class="line">  std::cout &lt;&lt; topLeftCorner(4 * m, 2, 3) &lt;&lt; std::endl;  <span class="comment">// calls the const version</span></div>
<div class="line">  topLeftCorner(m, 2, 3) *= 5;                           <span class="comment">// calls the non-const version</span></div>
<div class="line">  std::cout &lt;&lt; <span class="stringliteral">&quot;Now the matrix m is:&quot;</span> &lt;&lt; std::endl &lt;&lt; m &lt;&lt; std::endl;</div>
<div class="line">  <span class="keywordflow">return</span> 0;</div>
<div class="line">}</div>
<div class="ttc" id="aclassEigen_1_1Block_html"><div class="ttname"><a href="classEigen_1_1Block.html">Eigen::Block</a></div><div class="ttdoc">Expression of a fixed-size or dynamic-size block.</div><div class="ttdef"><b>Definition</b> Block.h:110</div></div>
<div class="ttc" id="aclassEigen_1_1DenseCoeffsBase_3_01Derived_00_01DirectWriteAccessors_01_4_html_a305528525395e6ec3610840723732ff1"><div class="ttname"><a href="classEigen_1_1DenseCoeffsBase_3_01Derived_00_01DirectWriteAccessors_01_4.html#a305528525395e6ec3610840723732ff1">Eigen::DenseCoeffsBase&lt; Derived, DirectWriteAccessors &gt;::derived</a></div><div class="ttdeci">constexpr Derived &amp; derived()</div><div class="ttdef"><b>Definition</b> EigenBase.h:49</div></div>
<div class="ttc" id="aclassEigen_1_1MatrixBase_html"><div class="ttname"><a href="classEigen_1_1MatrixBase.html">Eigen::MatrixBase</a></div><div class="ttdoc">Base class for all dense matrices, vectors, and expressions.</div><div class="ttdef"><b>Definition</b> MatrixBase.h:52</div></div>
<div class="ttc" id="agroup__matrixtypedefs_html_gac7aff16c198a3ac6e712ebbff4f353cc"><div class="ttname"><a href="group__matrixtypedefs.html#gac7aff16c198a3ac6e712ebbff4f353cc">Eigen::Matrix4d</a></div><div class="ttdeci">Matrix&lt; double, 4, 4 &gt; Matrix4d</div><div class="ttdoc">4×4 matrix of type double.</div><div class="ttdef"><b>Definition</b> Matrix.h:479</div></div>
</div><!-- fragment --><p> Output: </p><pre class="fragment">4 0 0
0 4 0
Now the matrix m is:
5 0 0 0
0 5 0 0
0 0 1 0
0 0 0 1
</pre>
```
https://github.com/user-attachments/assets/a98a46fa-2979-4bfd-a7b3-270df73ad6fc
