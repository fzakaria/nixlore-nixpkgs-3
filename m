From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] sendgrid-python: init at 6.1.1
Date: Mon, 03 Feb 2020 19:06:39 +0000
Message-ID: <78649.rc374284076@nixpkgs.nixlore.dev>
In-Reply-To: <78649.patch.4d359455d0f4@nixpkgs.nixlore.dev>
References: <78649@nixpkgs.nixlore.dev> <78649.patch.4d359455d0f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78649#discussion_r374284076
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sendgrid/default.nix b/pkgs/development/python-modules/sendgrid/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +
> +  doCheck = false; # fails due to missing file sendgrid/helpers/inbound/config.yml, https://github.com/sendgrid/sendgrid-python/issues/868
> + 
> + propagatedBuildInputs = [ flask pyyaml six pytest mock codecov coverage python-http-client];
> + 
> +  meta = with lib; {
> +    description = "Twilio SendGrid library for Python";
> +    homepage = https://pypi.org/project/sendgrid/;

This is just the pypi location
```suggestion
    homepage = "https://github.com/sendgrid/sendgrid-python";
```
