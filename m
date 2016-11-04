From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.mezzanine: fixes #19989
Date: Fri, 04 Nov 2016 12:43:04 +0000
Message-ID: <20152.c258421181@nixpkgs.nixlore.dev>
In-Reply-To: <20152@nixpkgs.nixlore.dev>
References: <20152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20152#issuecomment-258421181
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Packages shouldn't depend on a specific version by directly referring to the attribute. What I mean is, its not good to have `django_1_6` as a `buildInput`. Instead, use the approach as is done by `lti`, i.e., override `self`.

```
let 
  self' = (self.override {self = self';}) // {django = django_1_6;};
in .....

 propagatedBuildInputs = with self' [ django ... ];
```
