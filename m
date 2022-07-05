From: "zarelit" <zarelit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Wireguard doesn't bring up peers
Date: Tue, 05 Jul 2022 13:02:10 +0000
Message-ID: <63869.c1175034367@nixpkgs.nixlore.dev>
In-Reply-To: <63869@nixpkgs.nixlore.dev>
References: <63869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63869#issuecomment-1175034367
X-GitHub-Login: zarelit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Majiir you might want to use this PR https://github.com/NixOS/nixpkgs/pull/140890 
You can download the file from here: https://github.com/NixOS/nixpkgs/pull/140890/files then put in your configuration.nix something like

```nix
{... }:{
  disabledModules = [ "services/networking/wireguard.nix" ];
  imports = [ 
    # rest of the imports
    ./path/to/downloaded-pr-wireguard-module.nix
   ]; 
}
```
