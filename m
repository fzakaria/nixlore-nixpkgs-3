From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tcpdump: enable strictDeps, structuredAttrs
Date: Wed, 16 Dec 2026 03:58:04 +0000
Message-ID: <602777.c7758667774@nixpkgs.nixlore.dev>
In-Reply-To: <602777@nixpkgs.nixlore.dev>
References: <602777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602777#issuecomment-7758667774
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 602777`
Commit: `85fe84b62865bcf47e8c782477d6f80b5779ac50`

---
### `aarch64-darwin`

  ❌ 1 package failed to build:

- diffoscope

  ✅ 2 packages built:

- tcpdump
- tcpreplay

---

diffoscope
<pre>==================================== ERRORS ====================================
__________ ERROR collecting tests/comparators/test_openssh_pub_key.py __________
tests/comparators/test_openssh_pub_key.py:76: in &lt;module&gt;
    @skip_unless_tool_is_at_least(&quot;ssh-keygen&quot;, openssh_version, &quot;6.9&quot;)
     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
tests/utils/tools.py:125: in skip_unless_tool_is_at_least
    actual_ver = actual_ver()
                 ^^^^^^^^^^^^
tests/comparators/test_openssh_pub_key.py:44: in openssh_version
    out = subprocess.check_output((&quot;ssh&quot;, &quot;-V&quot;), stderr=subprocess.STDOUT)
          ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
/nix/store/93zqvq2rhmqvls0v90k6h96p29mrjcl6-python3-3.14.10/lib/python3.14/subprocess.py:473: in check_output
    return run(*popenargs, stdout=PIPE, timeout=timeout, check=True,
/nix/store/93zqvq2rhmqvls0v90k6h96p29mrjcl6-python3-3.14.10/lib/python3.14/subprocess.py:578: in run
    raise CalledProcessError(retcode, process.args,
E   subprocess.CalledProcessError: Command &#x27;(&#x27;ssh&#x27;, &#x27;-V&#x27;)&#x27; returned non-zero exit status 255.
=========================== short test summary info ============================
ERROR tests/comparators/test_openssh_pub_key.py - subprocess.CalledProcessError: Command &#x27;(&#x27;ssh&#x27;, &#x27;-V&#x27;)&#x27; returned non-zero exit status 255.
!!!!!!!!!!!!!!!!!!!! Interrupted: 1 error during collection !!!!!!!!!!!!!!!!!!!!
======================= 18 deselected, 1 error in 21.04s =======================</pre>
