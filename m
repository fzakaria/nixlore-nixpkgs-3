From: "aciceri" <aciceri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: calibre: No module named unrardll
Date: Sat, 13 Jun 2020 11:16:22 +0000
Message-ID: <86152.c643609100@nixpkgs.nixlore.dev>
In-Reply-To: <86152@nixpkgs.nixlore.dev>
References: <86152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86152#issuecomment-643609100
X-GitHub-Login: aciceri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@doronbehar Setting `unrarSupport = true` disables [this patch](https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/misc/calibre/dont_build_unrar_plugin.patch) which otherwise removes the rar support directly from the python code.
The `unrardll` library should be distrubuted directly with Calibre, @gebner opened [an issue](https://github.com/NixOS/nixpkgs/pull/12098) years ago where this was discussed.
