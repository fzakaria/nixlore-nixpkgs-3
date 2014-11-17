From: "aflatter" <aflatter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python 2.7.8 build fails on OSX Yosemite
Date: Mon, 17 Nov 2014 10:27:47 +0000
Message-ID: <4934.c63285085@nixpkgs.nixlore.dev>
In-Reply-To: <4934@nixpkgs.nixlore.dev>
References: <4934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4934#issuecomment-63285085
X-GitHub-Login: aflatter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@psnively Give this a try:

```
git clone https://github.com/joelteon/nixpkgs.git
cd $HOME/.nix-defexpr
ln -s /path/to/nixpkgs/repo/checkout nixpkgs
export NIXPKGS_PATH="nixpkgs=$HOME/.nix-defexpr/nixpkgs"
```

To make the change persistent, you'll want to add the environment variable to your `.profile`.
