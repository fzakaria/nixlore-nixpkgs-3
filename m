From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkPythonDerivation: let name default to ${pname}-${version}
Date: Fri, 03 Nov 2017 06:33:16 +0000
Message-ID: <31173.c341630468@nixpkgs.nixlore.dev>
In-Reply-To: <31173@nixpkgs.nixlore.dev>
References: <31173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31173#issuecomment-341630468
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`pname` and `version` are not (yet) mandatory parameters. That allows you to have an almost empty derivation name. I'm not sure what's preferable at this moment, not having to write `name = "${pname}-${version};`, or risking not having a name. I'll guess it will be rare for someone to forget passing in a (p)name.

---

Some more clarification. I very much like this change and want this to happen as well, but I think we need to be sure whether this is the right direction. That is, perhaps we should fill  in `pname` and `version` as much as possible. When most Python derivations have those attributes, we could then make this change, but at the same time also make `pname` and `version` mandatory. What do you think?
