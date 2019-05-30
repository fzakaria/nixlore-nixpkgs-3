From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Dropbox doesn't use a hash to verify its installer download
Date: Thu, 30 May 2019 06:40:45 +0000
Message-ID: <62108.c497222912@nixpkgs.nixlore.dev>
In-Reply-To: <62108@nixpkgs.nixlore.dev>
References: <62108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/62108#issuecomment-497222912
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Dropbox was a royal pain to deal with as alluded to in the referenced commit message:

```
The client's automatic updater is fixed; this obviates the need to
update Dropbox in Nixpkgs every time the client is updated upstream!
```

DB would stop working when it detected a new version, downloaded it and then tried auto-updating (which obviously doesn't work with a RO /nix/store).
