From: "coreyoconnor" <coreyoconnor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Firefox extension that uses native messaging does not work
Date: Mon, 29 Oct 2018 19:45:19 +0000
Message-ID: <47340.c434052314@nixpkgs.nixlore.dev>
In-Reply-To: <47340@nixpkgs.nixlore.dev>
References: <47340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47340#issuecomment-434052314
X-GitHub-Login: coreyoconnor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See also https://unix.stackexchange.com/questions/437248

I've done some tracing on this: Firefox is not looking in `MOZ_SYSTEM_DIR` for native messaging hosts. I suspect there was a change related to policies that disabled this.

Documentation is sparse on all fronts. I haven't determined what the correct directory should be. One reference said use `share` instead of `lib`. That did not work for me.

A temp workaround that did resolve the issue was to copy the manifest jsons under `~/.mozilla/native-messaging-hosts`.
