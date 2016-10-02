From: "groxxda" <groxxda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gpshell: wrap with gppcscconnectionplugin
Date: Sun, 02 Oct 2016 12:52:24 +0000
Message-ID: <19159.c250969866@nixpkgs.nixlore.dev>
In-Reply-To: <19159@nixpkgs.nixlore.dev>
References: <19159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19159#issuecomment-250969866
X-GitHub-Login: groxxda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What about `patchelf --set-rpath "${gppcscconnectionplugin}/lib:$(patchelf --print-rpath src/gpshell)" src-gpshell` to mimic the missing `--prefix-rpath`? But in general I agree that explicit options for `patchelf` to prepend / append would be handy
