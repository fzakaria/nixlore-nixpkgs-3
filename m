From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.looptime: 0.9 -> 0.10
Date: Sat, 26 Dec 2026 20:01:50 +0000
Message-ID: <607587.c8102029745@nixpkgs.nixlore.dev>
In-Reply-To: <607587@nixpkgs.nixlore.dev>
References: <607587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607587#issuecomment-8102029745
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 607587`
Commit: `888fe113bb545ae41b4a06dd444513bfd200fa7a`

---
### `x86_64-linux`

  ❌ 28 packages failed to build:

- python314Packages.argostranslate
- python314Packages.cltk
- python314Packages.disnake
- python314Packages.defeatbeta-api
- python314Packages.fireworks-ai
- python314Packages.fastai
- python314Packages.k-diffusion
- python314Packages.langchain-fireworks
- libretranslate (python314Packages.libretranslate)
- python314Packages.pysbd
- python314Packages.spacy
- python314Packages.spacy-curated-transformers
- python314Packages.spacy-loggers
- python314Packages.spacy-lookups-data
- python314Packages.spacy-transformers
- python314Packages.kokoro
- python314Packages.textnets
- python314Packages.textacy
- python314Packages.translatehtml
- owocr
- python314Packages.wandb
- python314Packages.argos-translate-files
- python314Packages.skrl
- python314Packages.torchtitan
- tts
- python314Packages.unstructured
- unstructured-api
- alpaca

  ✅ 4 packages built:

- python314Packages.kmock
- python314Packages.kopf
- python314Packages.looptime
- python315Packages.looptime

---

python314Packages.disnake
<pre>    |     warnings.warn(pytest.PytestUnraisableExceptionWarning(msg))
    |     ~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
    | pytest.PytestUnraisableExceptionWarning: Exception ignored while finalizing socket &lt;socket.socket fd=6, family=1, type=1, proto=0&gt;: None
    |
    +---------------- 3 ----------------
    | Traceback (most recent call last):
    |   File &quot;/nix/store/m25558qh08q0f75xw8nkmffjhnrm55n6-python3-3.14.11/lib/python3.14/asyncio/base_events.py&quot;, line 765, in __del__
    |     _warn(f&quot;unclosed event loop {self!r}&quot;, ResourceWarning, source=self)
    |     ~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
    | ResourceWarning: unclosed event loop &lt;_UnixSelectorEventLoop running=False closed=False debug=False&gt;
    |
    | The above exception was the direct cause of the following exception:
    |
    | Traceback (most recent call last):
    |   File &quot;/nix/store/pj1jrpvasywq3wgdjs296hxrrg62iw14-python3.14-pytest-9.2.0/lib/python3.14/site-packages/_pytest/unraisableexception.py&quot;, line 63, in collect_unraisable
    |     warnings.warn(pytest.PytestUnraisableExceptionWarning(msg))
    |     ~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
    | pytest.PytestUnraisableExceptionWarning: Exception ignored while calling deallocator &lt;function BaseEventLoop.__del__ at 0x7ffff5971590&gt;: None
    |
    +------------------------------------</pre>
