From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] overlays: (partially) recursive merge
Date: Fri, 18 Jan 2019 12:37:11 +0000
Message-ID: <54266.c455532487@nixpkgs.nixlore.dev>
In-Reply-To: <54266@nixpkgs.nixlore.dev>
References: <54266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54266#issuecomment-455532487
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh oh, this is another problem, which isn't related to this PR. Probably I made a bad example...

You surely have to create python packages correctly, however this change is about to merge namespaces correctly. For example, it allows creating aliases, overrides and new packages conveniently:

```
self: super: {
   pythonPackages.django = self.pythonPackages.django_2_0;
   pythonPackages.nanomsg = self.pythonPackages.buildPythonPackage {
        name = "nanomsg-1.0";
        buildInputs = with self.pythonPackages; [ ... ];
        ...
    };
}
```
Can you show me, in which way this should break?
