From: "regellosigkeitsaxiom" <regellosigkeitsaxiom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] More correct form of /etc/hosts
Date: Fri, 07 Jul 2017 19:38:54 +0000
Message-ID: <27105.c313774340@nixpkgs.nixlore.dev>
In-Reply-To: <27105@nixpkgs.nixlore.dev>
References: <27105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27105#issuecomment-313774340
X-GitHub-Login: regellosigkeitsaxiom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@volth I agree with you point that extra option for such trivial and rare thing is overkill.

However I think that doing it exactly the way you proposed will break config transparency. Main reason is that option is named `extraHosts` and given its type it is expected to append its content to config file verbatim. Handling line starting with 127.0.0.1 in a special way breaks this convention, makes it less transparent to user, needs parsing of raw text, which is easy both in implementation and introducing bugs, and surely is not the best thing given that Nix Expression is a typed language.

Simply dropping `127.0.0.1 localhost` if user specified `127.0.0.1 something` will give user a chance to shoot its own leg by forgetting to add `localhost`, which I consider a bad thing.

I suppose that this form should better implement you intention:
```Nix
{
  networking.hosts = {
    "127.0.0.1" = [ "foo.example.com" ];
    "192.168.0.2" = [ "fileserver.local" "nameserver.local" ];
  };
}
```
This way it can be trivially and safely merged into /etc/hosts in expected way.
