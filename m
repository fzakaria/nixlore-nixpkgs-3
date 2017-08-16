From: "Hodapp87" <Hodapp87@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: 'caffe' broken with CUDA
Date: Wed, 16 Aug 2017 15:41:33 +0000
Message-ID: <28319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28319
X-GitHub-Login: Hodapp87
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Attempting to install `caffe`, e.g. with `nix-shell -p caffe`, fails in the build process. The issue disappears if I override `cudaSupport` to false.

The build produces several instances of:
```
In file included from /nix/store/l87rid0kw82lmkp1pnqcsk91kqpjz0jb-cudatoolkit-7.0.28/include/cuda_runtime.h:62:0,
                 from <command-line>:0:
/nix/store/l87rid0kw82lmkp1pnqcsk91kqpjz0jb-cudatoolkit-7.0.28/include/host_config.h:105:2: warning: #warning -- unsupported GNU version! gcc 4.10 and up are not supported! [-Wcpp]
 #warning -- unsupported GNU version! gcc 4.10 and up are not supported!
  ^
```
followed by:
```
/nix/store/k1rsb3v6yg13x9q32z66map7cp99vn21-gcc-5.4.0/include/c++/5.4.0/bits/locale_classes.h:784:8: error: expected initializer before '<' token
     locale::id collate<_CharT>::id;
        ^
/nix/store/k1rsb3v6yg13x9q32z66map7cp99vn21-gcc-5.4.0/include/c++/5.4.0/bits/locale_classes.h:789:23: error: expected initializer before '<' token
     collate<char>::_M_compare(const char*, const char*) const throw();
                       ^
/nix/store/k1rsb3v6yg13x9q32z66map7cp99vn21-gcc-5.4.0/include/c++/5.4.0/bits/locale_classes.h:793:26: error: expected initializer before '<' token
     collate<char>::_M_transform(char*, const char*, size_t) const throw();
                          ^
/nix/store/k1rsb3v6yg13x9q32z66map7cp99vn21-gcc-5.4.0/include/c++/5.4.0/bits/locale_classes.h:798:23: error: expected initializer before '<' token
     collate<wchar_t>::_M_compare(const wchar_t*, const wchar_t*) const throw();
                       ^
/nix/store/k1rsb3v6yg13x9q32z66map7cp99vn21-gcc-5.4.0/include/c++/5.4.0/bits/locale_classes.h:802:26: error: expected initializer before '<' token
     collate<wchar_t>::_M_transform(wchar_t*, const wchar_t*, size_t) const throw();
                          ^
/nix/store/k1rsb3v6yg13x9q32z66map7cp99vn21-gcc-5.4.0/include/c++/5.4.0/bits/locale_classes.h:807:31: error: reference to 'collate' is ambiguous
     class _GLIBCXX_NAMESPACE_CXX11 collate_byname : public collate<_CharT>
                               ^
/nix/store/k1rsb3v6yg13x9q32z66map7cp99vn21-gcc-5.4.0/include/c++/5.4.0/bits/locale_classes.h:633:7: note: candidates are: template<class _CharT> class std::collate
     class _GLIBCXX_NAMESPACE_CXX11 collate : public locale::facet
       ^
/nix/store/k1rsb3v6yg13x9q32z66map7cp99vn21-gcc-5.4.0/include/c++/5.4.0/bits/localefwd.h:160:31: note:                 template<class _CharT> class std::__cxx11::collate
/nix/store/k1rsb3v6yg13x9q32z66map7cp99vn21-gcc-5.4.0/include/c++/5.4.0/bits/locale_classes.h:807:38: error: expected template-name before '<' token
     class _GLIBCXX_NAMESPACE_CXX11 collate_byname : public collate<_CharT>
                                      ^
/nix/store/k1rsb3v6yg13x9q32z66map7cp99vn21-gcc-5.4.0/include/c++/5.4.0/bits/locale_classes.h:807:38: error: expected '{' before '<' token
/nix/store/k1rsb3v6yg13x9q32z66map7cp99vn21-gcc-5.4.0/include/c++/5.4.0/bits/locale_classes.h:807:38: error: expected unqualified-id before '<' token
/nix/store/k1rsb3v6yg13x9q32z66map7cp99vn21-gcc-5.4.0/include/c++/5.4.0/bits/locale_classes.tcc: In member function 'bool std::locale::operator()(const std::__cxx11::basic_string<_CharT, _Traits, _Alloc>&, const std::__cxx11::basic_string<_CharT, _Traits, _Alloc>&) const':
/nix/store/k1rsb3v6yg13x9q32z66map7cp99vn21-gcc-5.4.0/include/c++/5.4.0/bits/locale_classes.tcc:84:9: error: 'collate' does not name a type
       typedef std::collate<_CharT> __collate_type;
         ^
/nix/store/k1rsb3v6yg13x9q32z66map7cp99vn21-gcc-5.4.0/include/c++/5.4.0/bits/locale_classes.tcc:85:7: error: '__collate_type' does not name a type
       const __collate_type& __collate = use_facet<__collate_type>(*this);
       ^
/nix/store/k1rsb3v6yg13x9q32z66map7cp99vn21-gcc-5.4.0/include/c++/5.4.0/bits/locale_classes.tcc:86:9: error: '__collate' was not declared in this scope
       return (__collate.compare(__s1.data(), __s1.data() + __s1.length(),
         ^
/nix/store/k1rsb3v6yg13x9q32z66map7cp99vn21-gcc-5.4.0/include/c++/5.4.0/bits/locale_classes.tcc: At global scope:
/nix/store/k1rsb3v6yg13x9q32z66map7cp99vn21-gcc-5.4.0/include/c++/5.4.0/bits/locale_classes.tcc:149:8: error: expected initializer before '<' token
     collate<_CharT>::_M_compare(const _CharT*, const _CharT*) const throw ()
        ^
/nix/store/k1rsb3v6yg13x9q32z66map7cp99vn21-gcc-5.4.0/include/c++/5.4.0/bits/locale_classes.tcc:155:8: error: expected initializer before '<' token
     collate<_CharT>::_M_transform(_CharT*, const _CharT*, size_t) const throw ()
        ^
/nix/store/k1rsb3v6yg13x9q32z66map7cp99vn21-gcc-5.4.0/include/c++/5.4.0/bits/locale_classes.tcc:161:8: error: expected initializer before '<' token
     do_compare(const _CharT* __lo1, const _CharT* __hi1,
        ^
/nix/store/k1rsb3v6yg13x9q32z66map7cp99vn21-gcc-5.4.0/include/c++/5.4.0/bits/locale_classes.tcc:197:34: error: expected nested-name-specifier before 'collate'
/nix/store/k1rsb3v6yg13x9q32z66map7cp99vn21-gcc-5.4.0/include/c++/5.4.0/bits/locale_classes.tcc:197:41: error: expected initializer before '<' token
/nix/store/k1rsb3v6yg13x9q32z66map7cp99vn21-gcc-5.4.0/include/c++/5.4.0/bits/locale_classes.tcc:256:8: error: expected initializer before '<' token
     do_hash(const _CharT* __lo, const _CharT* __hi) const
        ^
/nix/store/k1rsb3v6yg13x9q32z66map7cp99vn21-gcc-5.4.0/include/c++/5.4.0/bits/locale_classes.tcc:270:23: error: 'collate' is not a class template
   extern template class collate<char>;
                       ^
/nix/store/k1rsb3v6yg13x9q32z66map7cp99vn21-gcc-5.4.0/include/c++/5.4.0/bits/locale_classes.tcc:270:23: error: template argument required for 'class collate'
/nix/store/k1rsb3v6yg13x9q32z66map7cp99vn21-gcc-5.4.0/include/c++/5.4.0/bits/locale_classes.tcc:271:23: error: 'collate_byname' is not a class template
   extern template class collate_byname<char>;
                       ^
/nix/store/k1rsb3v6yg13x9q32z66map7cp99vn21-gcc-5.4.0/include/c++/5.4.0/bits/locale_classes.tcc:271:23: error: template argument required for 'class collate_byname'
/nix/store/k1rsb3v6yg13x9q32z66map7cp99vn21-gcc-5.4.0/include/c++/5.4.0/bits/locale_classes.tcc:273:23: error: 'collate' is not a template function
/nix/store/k1rsb3v6yg13x9q32z66map7cp99vn21-gcc-5.4.0/include/c++/5.4.0/bits/locale_classes.tcc:273:30: error: expected ';' before '<' token
/nix/store/k1rsb3v6yg13x9q32z66map7cp99vn21-gcc-5.4.0/include/c++/5.4.0/bits/locale_classes.tcc:277:22: error: parse error in template argument list
/nix/store/k1rsb3v6yg13x9q32z66map7cp99vn21-gcc-5.4.0/include/c++/5.4.0/bits/locale_classes.tcc:277:22: error: template-id 'has_facet<<expression error> >' for 'bool std::has_facet(const std::locale&)' does not match any template declaration
/nix/store/k1rsb3v6yg13x9q32z66map7cp99vn21-gcc-5.4.0/include/c++/5.4.0/bits/locale_classes.tcc:282:23: error: 'collate' is not a class template
   extern template class collate<wchar_t>;
                       ^
/nix/store/k1rsb3v6yg13x9q32z66map7cp99vn21-gcc-5.4.0/include/c++/5.4.0/bits/locale_classes.tcc:282:23: error: template argument required for 'class collate'
/nix/store/k1rsb3v6yg13x9q32z66map7cp99vn21-gcc-5.4.0/include/c++/5.4.0/bits/locale_classes.tcc:283:23: error: 'collate_byname' is not a class template
   extern template class collate_byname<wchar_t>;
                       ^
/nix/store/k1rsb3v6yg13x9q32z66map7cp99vn21-gcc-5.4.0/include/c++/5.4.0/bits/locale_classes.tcc:283:23: error: template argument required for 'class collate_byname'
/nix/store/k1rsb3v6yg13x9q32z66map7cp99vn21-gcc-5.4.0/include/c++/5.4.0/bits/locale_classes.tcc:285:23: error: 'collate' is not a template function
/nix/store/k1rsb3v6yg13x9q32z66map7cp99vn21-gcc-5.4.0/include/c++/5.4.0/bits/locale_classes.tcc:285:30: error: expected ';' before '<' token
/nix/store/k1rsb3v6yg13x9q32z66map7cp99vn21-gcc-5.4.0/include/c++/5.4.0/bits/locale_classes.tcc:289:22: error: parse error in template argument list
/nix/store/k1rsb3v6yg13x9q32z66map7cp99vn21-gcc-5.4.0/include/c++/5.4.0/bits/locale_classes.tcc:289:22: error: template-id 'has_facet<<expression error> >' for 'bool std::has_facet(const std::locale&)' does not match any template declaration
make: *** [Makefile:531: .build_release/cuda/src/caffe/layers/softmax_layer.o] Error 1
builder for ‘/nix/store/3pfah73df5l38hxssvg4x9jyx8qwjhr0-caffe-git-2015-07-02.drv’ failed with exit code 2
error: build of ‘/nix/store/3pfah73df5l38hxssvg4x9jyx8qwjhr0-caffe-git-2015-07-02.drv’ failed
/run/current-system/sw/bin/nix-shell: failed to build all dependencies
```
Appears to be related to the following:

- https://gist.github.com/wangruohui/679b05fcd1466bb0937f (not relevant - these headers already have #warning, not #error)
- https://github.com/BVLC/caffe/issues/4492
- https://github.com/BVLC/caffe/issues/3046
- https://groups.google.com/forum/#!msg/caffe-users/a6TDx89IByY/49ZD6rtyCwAJ

I have tried a couple different things using the same expression on a caffe fork, albeit not precisely this one, but haven't had success with any of them:

1. Overriding `cc` to `pkgs.gcc49` in `stdenv` for the build itself. It fails because (I am guessing) the dependencies were all built with GCC 5.2.
2. Overriding `stdenv` as above but also in every `buildInput`. Build fails in leveldb with errors like:
```
db_bench_tree_db.cc:(.text._ZN12kyotocabinet6HashDB9trim_fileERKSs[_ZN12kyotocabinet6HashDB9trim_fileERKSs]+0xa8): undefined reference to `kyotocabinet::File::open(std::string const&, unsigned int, long)'
```
3. Modifying `Makefile` so that NVCC calls GCC 4.9, but CXX calls newer GCC (with ` -D_GLIBCXX_USE_CXX11_ABI=0`). Protobuf errors remain, like:
```
.build_release/lib/libcaffe.so: undefined reference to `google::protobuf::internal::WireFormatLite::WriteStringMaybeAliased(int, std::string const&, google::protobuf::io::CodedOutputStream*)'
```
### Steps to reproduce

`nix-shell -p caffe`

## Technical details

* System: 17.03.1504.94941cb045
* Nix version: nix-env (Nix) 1.11.11
* Nixpkgs version: "17.03.1504.94941cb045"
* Sandboxing enabled: Yes

I see the same issue on latest nixpkgs master too.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/28319
