From: "teh" <teh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/78] Adding setcap-wrapper functionality to Nix
Date: Wed, 25 Jan 2017 19:25:26 +0000
Message-ID: <16654.c275206924@nixpkgs.nixlore.dev>
In-Reply-To: <16654@nixpkgs.nixlore.dev>
References: <16654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16654#issuecomment-275206924
X-GitHub-Login: teh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Great stuff, thanks! For others, I'm doing:

```
git remote add awakenetworks https://github.com/awakenetworks/nixpkgs
git fetch
git checkout parnell/setcap-wrappers 
export NIX_PATH=nixpkgs=/home/tom/src/nixpkgs:.
```

I'm then deploying a DO machine with nixops (needs master, apologies, but ec2 should work fine) because I don't have enough RAM for local boxes:

```
{
  resources.sshKeyPairs.ssh-key = {};

  test1 = { config, pkgs, ... }: {
    deployment = {
      targetEnv = "digitalOcean";
      digitalOcean.size = "512mb";
      digitalOcean.region = "ams2";
    };
  };
}
```

@ixmatus what kind of stuff do you think we should test most?
