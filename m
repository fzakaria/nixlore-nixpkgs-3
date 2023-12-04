From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: consul: cluster encryption key ends up in world-readable /nix/store
Date: Mon, 04 Dec 2023 03:57:45 +0000
Message-ID: <54334.c1837800926@nixpkgs.nixlore.dev>
In-Reply-To: <54334@nixpkgs.nixlore.dev>
References: <54334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54334#issuecomment-1837800926
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here is an example using agenix.

create file

```
echo "{\"encrypt\": \"$(nix run nixpkgs#consul keygen)\"}" | ragenix --identity $AGE_IDENTITY_FILE --editor - --edit roles/grid/consul-gossip-encrypt.age
```

enable extraConfigFiles:

```nix
age.secrets."consul-gossip-encrypt.json" = {
  file = ./consul-gossip-encrypt.age;
  owner = "consul";
};

services.consul = {
  enable = true;

  extraConfigFiles = [
    config.age.secrets."consul-gossip-encrypt.json".path
  ];
};
```
