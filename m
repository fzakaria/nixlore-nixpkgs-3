From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Libiconv in build inputs leads to subtly broken cflags on Linux
Date: Wed, 26 Oct 2016 14:05:13 +0000
Message-ID: <19895.c256357597@nixpkgs.nixlore.dev>
In-Reply-To: <19895@nixpkgs.nixlore.dev>
References: <19895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19895#issuecomment-256357597
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My fear with `libiconvOrNull` is that people might assume derivation references are non-null (e.g., map over a list of them and ask for `.bin` on them). My ideal path forward would be to make it "no big deal" to have `glibc` as a `buildInput`, but that mostly stems from the preferences I outlined in #6166
