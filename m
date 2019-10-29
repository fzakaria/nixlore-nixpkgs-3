From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/pam: safe defaults for pam_ssh_agent_auth
Date: Tue, 29 Oct 2019 21:50:32 +0000
Message-ID: <62317.rc340343264@nixpkgs.nixlore.dev>
In-Reply-To: <62317.patch.fdecc4d6397d@nixpkgs.nixlore.dev>
References: <62317@nixpkgs.nixlore.dev> <62317.patch.fdecc4d6397d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62317#discussion_r340343264
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/pam.nix b/nixos/modules/security/pam.nix
> @@ -719,6 +746,14 @@ in
>  
>    config = {
>  
> +    assertions = [
> +      { assertion = !config.security.pam.enableSSHAgentAuth;
> +        message = ''
> +          This option has been deprecated due to a security vunerability. Read

```suggestion
          This option has been deprecated due to a security vulnerability. Read
```
