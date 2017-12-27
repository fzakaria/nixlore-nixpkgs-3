From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] werkzeug: patch reloader to find nix wrapped python scripts
Date: Wed, 27 Dec 2017 08:19:56 +0000
Message-ID: <33094.c354073833@nixpkgs.nixlore.dev>
In-Reply-To: <33094@nixpkgs.nixlore.dev>
References: <33094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33094#issuecomment-354073833
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, because the script is being given a shebang, it should not be run anymore like `python script`. This is a bug in `werkzeug`, it should not insert `sys.executable` in https://github.com/pallets/werkzeug/blob/0.13/werkzeug/_reloader.py#L58.
