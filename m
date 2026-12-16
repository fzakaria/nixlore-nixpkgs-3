From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] musescore: enable MUSE_MODULE_NETWORK_WEBSOCKET
Date: Wed, 16 Dec 2026 08:58:40 +0000
Message-ID: <602260.c7764823810@nixpkgs.nixlore.dev>
In-Reply-To: <602260@nixpkgs.nixlore.dev>
References: <602260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602260#issuecomment-7764823810
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Still too long. The commit message should consist of a title and a `Assisted-by` closure. The PR description too is still way too long.
> 
> I don't understand why the PR description is supposedly too long.

I'm talking about this text you removed from the PR description:

> ## Verification
> Built the package from this branch on x86_64-linux; the result links Qt WebSockets, which the unpatched package does not:[/-]
> ```console[/-]
> $ ldd $(readlink -f result/libexec/mscore) | grep -i webSocket[/-]
>  libQt6WebSockets.so.6 => /nix/store/9lbniacdqgamb154azxjpw5xyvq1f77i-qtwebsockets-6.12.1/lib/libQt6WebSockets.so.6[/-]
> $ ldd $(readlink -f $(command -v mscore)) | grep -i webSocket # unpatched[/-]
> # (no output)[/-]
> ```[/-]
> Runtime check with [mcp-musescore](https://github.com/ghchen99/mcp-musescore), a plugin that bridges an MCP server to MuseScore over WebSocket. Running the plugin in a throwaway MuseScore profile against its local broker:[/-]
> - patched build: the plugin connects and registers its score, e.g.[/-]
>  `{"instances":[{"name":"input","title":"Untitled score","numMeasures":8,"nstaves":2,...}],"count":1}`[/-]
> - unpatched build: every attempt fails with `not registered creator for api: MuseApi.Websocket` and no instance appears[/-]
> The plugin's own headless test suite passes against the patched binary:[/-]
> `pytest tests/test_plugin_headless.py tests/test_mscz.py` → `91 passed, 1 xfailed`.[/-]
> `nixpkgs-review` on the branch (before opening this PR): one package updated and built (`musescore`), no reverse-dependency rebuilds, no failures.[/-]

TBH you don't need to run these `readlink`+`ldd` commands to verify this - I would have believed you that you have really found this `cmake` flag useful and that you tested it works for you like a human - just open the software and try to use the feature you were missing.

> It follows the PR template

That was good! Too bad you removed it, but I will merge this anyway. Also, this text from your previous PR description is not necessary as well:

> Not tested: aarch64-linux, aarch64-darwin.[/-]
> ## AI assistance disclosure[/-]
> This change and the local verification above were prepared with an AI coding agent: **OpenCode**, model **DeepSeek V4.1 Flash**. It is recorded in the commit's `Assisted-by:` trailer, as required by the [automation/AI policy].[/-]
> The verification tooling was also prepared with the agent and run locally: a custom probe plugin that reports `typeof api.websocket` in converter mode, a variant of the mcp-musescore plugin that starts the bridge automatically in a throwaway profile, the project's own broker, and the mcp-musescore test suite against the patched binary. The submitter has reviewed the diff, the test results and this description, and is responsible for the contribution.

If you have just left he `[ ] aarch64-darwin` and `[ ] aarch64-linux` enumerated list items unchecked, that whole pile of text would have been obvious.



> Regarding the commit message: What you're asking is explicitly the opposite of what is written in the [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#writing-good-commit-messages). It explicitly asks for:
> 
> > It's important to include relevant information in the commit message, so others can later understand why a change was made. While this potentially can be understood by reading code, PR discussion or upstream changes, doing so often requires a lot of work.

Yes but there's a more fundamental code writing idiom to follow: _Don't write things twice!_ You (or your AI (or you are a fully autonomous agent - who knows 😄)) basically wrote the same explanation in different words in the commit message and in the the Nix expression's comment. That violates the above rule. I agree that it can be sometimes hard to decide whether a code comment or a commit message is the proper place to explain things, but that is too much for me to explain in a single comment here in this thread.

> It also says nothing like "commit message should consist of a title and a `Assisted-by` closure",

I agree, this is not a general rule of thumb for Nixpkgs. I requested that due to the fact the comment at the Nix expression was enough.
