From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Make gem config overridable by version
Date: Mon, 20 Mar 2017 15:08:45 +0000
Message-ID: <24080.c287788892@nixpkgs.nixlore.dev>
In-Reply-To: <24080@nixpkgs.nixlore.dev>
References: <24080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24080#issuecomment-287788892
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm. I don't remember by heart, is `attrs.version` available? If yes we could switch based on the version.

Pseudo code:
```
tzinfo = attrs: if lib.versionGreaterThan attrs.version, "1.3" then 
  {
    dontBuild = false;
    postPatch = ''
      substituteInPlace lib/tzinfo/zoneinfo_data_source.rb \
        --replace "/usr/share/zoneinfo" "${tzdata}/share/zoneinfo"
    '';
  }
 else {};
```
