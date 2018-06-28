From: "Synthetica9" <Synthetica9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: atom-beta: broken build of 1.29.0-beta
Date: Thu, 28 Jun 2018 14:35:10 +0000
Message-ID: <42618.c401056612@nixpkgs.nixlore.dev>
In-Reply-To: <42618@nixpkgs.nixlore.dev>
References: <42618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42618#issuecomment-401056612
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@szeck87 Ah, I see why that is happening. In atom.sh, there are the following lines:

```
case $(basename $0) in
  atom-beta)
    CHANNEL=beta
    ;;
  atom-dev)
    CHANNEL=dev
    ;;
  *)
    CHANNEL=stable
    ;;
esac
```

These lines are normally fine, but since we use `wrapProgram`, we overwrite the name of the executable being called, so the channel defaults to `stabel`. This causes problems further down in the script. You should probably open a new issue for this tbh.
