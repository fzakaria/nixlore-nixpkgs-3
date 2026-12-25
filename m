From: "zibaone" <zibaone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] kodiPackages.sendtokodi: 0.9.924 -> 0.11.3
Date: Fri, 25 Dec 2026 22:13:48 +0000
Message-ID: <570970.c8077676175@nixpkgs.nixlore.dev>
In-Reply-To: <570970@nixpkgs.nixlore.dev>
References: <570970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570970#issuecomment-8077676175
X-GitHub-Login: zibaone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the review.

- **Managed sources / Deno:** you were right — the downloaded yt-dlp had no Deno path. The package's `postPatch` now patches the add-on's `_find_in_path()` (in `core/deno_manager.py`) to fall back to the packaged Deno, so `stable`/`nightly` also get `js_runtimes.deno.path`. They still use yt-dlp's `ejs:github` fallback for the solver LIB script (the `yt_dlp_ejs` link stays system-only): a one-time download, cached by yt-dlp.
- **Deno buttons:** disabled both (`deno_select_version_action`, `deno_update_now_action`) with `<enable>false</enable>`; upstream Deno builds do not run on NixOS.
- **`yt_dlp_ejs` link:** I believe it is still needed — yt-dlp bundles `yt.solver.core.js` but not `yt.solver.lib.js`; without `yt_dlp_ejs`, the LIB script is fetched from GitHub at runtime.

Updated in `91af733956c6`.

Disclosure (automation/AI policy): this reply was prepared with the assistance of an LLM tool — Hermes Agent, primary model `deepseek-v4.1-flash` — and reviewed, verified and posted by me.
