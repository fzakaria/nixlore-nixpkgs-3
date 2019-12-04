From: "tbenst" <tbenst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pythonPackages.mlflow: init at 1.4.0
Date: Wed, 04 Dec 2019 17:03:20 +0000
Message-ID: <74091.c561738077@nixpkgs.nixlore.dev>
In-Reply-To: <74091@nixpkgs.nixlore.dev>
References: <74091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74091#issuecomment-561738077
X-GitHub-Login: tbenst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jonringer I think this is what you mean? Doesn't apply to subprocess :/:

configuration.nix:
```
let
  python = pkgs.python37.withPackages (ps: with ps; [ mlflow ])
in 
{
  environment.systemPackages = [ python ];
}
```

```
> mlflow server
ModuleNotFoundError: No module named 'mlflow'
```

Edit: I suppose I could write my own `gunicorn` command...? And avoid the vars set by `gunicorn` and `.gunicorn-wrapped`
