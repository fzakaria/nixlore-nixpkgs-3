From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: clang doesn't provide symlink from gcc to clang
Date: Tue, 29 Aug 2017 16:15:12 +0000
Message-ID: <28647.c325715491@nixpkgs.nixlore.dev>
In-Reply-To: <28647@nixpkgs.nixlore.dev>
References: <28647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28647#issuecomment-325715491
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ThomasMader we've generally avoided the compatibility lie that Xcode provides, preferring instead to catch things that expect `gcc` figure out if they actually depend on `gcc` or switch them to use `cc`. It's a question of "do you want to silently do something that's 99% of the time the right thing but will cause really painful-to-track-down issues 1% of the time" vs. "do you want to fix programs that assume `gcc` 10% of the time". I generally prefer the latter approach and in practice most software respects `$CC` or other common generic C compiler mechanisms.
