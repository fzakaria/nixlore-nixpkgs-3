From: "mrVanDalo" <mrVanDalo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/syncthing: simple versioning
Date: Sat, 02 Nov 2019 09:36:09 +0000
Message-ID: <72268.c549027454@nixpkgs.nixlore.dev>
In-Reply-To: <72268@nixpkgs.nixlore.dev>
References: <72268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72268#issuecomment-549027454
X-GitHub-Login: mrVanDalo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aanderse  I guess not. One of the problems I had with understanding the other types for versioning is on how to model the different types as nixos module.

Most simple setup, "keep n versions" and "keep versions for n days". Than it would be something like
```
versioning = {
  type = enum ["none" "versions" "days"];
  keep = int;
};
```

But I guess this will instantly clash with the next type of version which is available by syncthing.
