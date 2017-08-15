From: "casey" <casey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] services.mpd: allow configuring playlist directory
Date: Tue, 15 Aug 2017 23:09:14 +0000
Message-ID: <28252.c322613799@nixpkgs.nixlore.dev>
In-Reply-To: <28252@nixpkgs.nixlore.dev>
References: <28252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28252#issuecomment-322613799
X-GitHub-Login: casey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@joachifm So for the `musicDirectory` option, its default is `"${cfg.dataDir}/music"`. Which form should defaultText be in:

String literal, doesn't change if default changes:
`defaultText = "/var/lib/mpd/music"`

Use the default directly, not actually sure if this is possible:
`defaultText = "${cfg.dataDir.default}/music"`

Pull the dataDir default to somewhere else in the program, then use it:

```
let
  dataDirDefault = "/var/lib/${name}"
in {
...
  # in musicDirectory option
  defaultText = "${dataDirDefault}/music"

  # in dataDir option
  default = $dataDirDefault
  defaultText = $dataDirDefault
...
}
```
