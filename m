From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ipxe: ebf2eaf515e46abd43bc798e7e4ba77bfe529218 --> 1.20.1
Date: Wed, 22 Jan 2020 01:16:05 +0000
Message-ID: <78150.c576962797@nixpkgs.nixlore.dev>
In-Reply-To: <78150@nixpkgs.nixlore.dev>
References: <78150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78150#issuecomment-576962797
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since we are no longer using a specific revision, but a release tag, then it's not necessary to name it like this. It should be done to just use `pname = "ipxe";` and "version = "1.20.1";".

And then we can use `fetchFromGithub` like this:

```
    src = fetchFromGitHub {
      owner = "ipxe";
      repo = "ipxe";
      rev = "v1.20.1";
      sha256 = "0w7h7y97gj9nqvbmsg1zp6zj5mpbbpckqbbx7bpp6k3ahy5fk8zp";
    };
```
