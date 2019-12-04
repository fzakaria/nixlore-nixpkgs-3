From: "tbenst" <tbenst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pythonPackages.mlflow: init at 1.4.0
Date: Wed, 04 Dec 2019 19:46:33 +0000
Message-ID: <74091.c561809759@nixpkgs.nixlore.dev>
In-Reply-To: <74091@nixpkgs.nixlore.dev>
References: <74091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74091#issuecomment-561809759
X-GitHub-Login: tbenst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Got it working! Trick was to manually replicate the basic `gunicorn` script that is generated from `setup.py`, and allow wrapPython to do it's thing in `postFixup`. 

edit: might be a more elegant approach in https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/version-management/sourcehut/default.nix but not clear if that would work, so I'm content for now
