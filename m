From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rabbitmq: 3.5.8 -> 3.6.6
Date: Thu, 09 Feb 2017 20:48:42 +0000
Message-ID: <22573.c278768885@nixpkgs.nixlore.dev>
In-Reply-To: <22573@nixpkgs.nixlore.dev>
References: <22573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22573#issuecomment-278768885
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@grahamc, the upstream patches mentionned by the Redhat bugreport [1]
can not be easily applied on our RabbitMQ release. So, it seems this is not trivial to
fix in 16.09.

I tryied this `patches` expression:
```
  patches = [
    (fetchpatch {
      url = "https://github.com/rabbitmq/rabbitmq-management/commit/5ebc159d3f65ab230e3f261e81ee49d00ebc57c3.patch";
      sha256 = "03s41vdily84fjxrprvrggf5421f3ky8lxn68xvz547z956mnb20";
    })
    (fetchpatch {
      url = "https://github.com/rabbitmq/rabbitmq-management/commit/298d86fe8cb6865bf50cf91f274b1872cb7bd7ba.patch";
      sha256 = "092zkl9ixlhficmlckbdmz58hg6jpm2qj3x1gvgms6yhr5w3lcl8";
    })
    ];

```

[1] https://bugzilla.redhat.com/show_bug.cgi?id=CVE-2015-8786
