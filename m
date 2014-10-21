From: "Fuuzetsu" <Fuuzetsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Hydra serves GHC 7.8.x binaries for Darwin that contain a broken Haddock executable
Date: Tue, 21 Oct 2014 22:09:13 +0000
Message-ID: <2689.c60007225@nixpkgs.nixlore.dev>
In-Reply-To: <2689@nixpkgs.nixlore.dev>
References: <2689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2689#issuecomment-60007225
X-GitHub-Login: Fuuzetsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

More info: about nothing I can find uses `--package` as shown in the OP. `--package` did exist in Haddock but was removed with `2.0.0` release.

`--verbose` also did exist, but it was removed in Haddock 302651f5b7182061f0459d71cf3e17189bf2ca64 , 2008

So clearly something is thinking we have old Haddock. Now let's look at Cabal repo. In Cabal/Distribution/Simple/Haddock.hs there's this little guy:

```
      isVersion2_5  = version >= Version [2,5]  []
      isVersion2_14 = version >= Version [2,14] []
      verbosityFlag
       | isVersion2_5 = "--verbosity=1"
       | otherwise = "--verbose"
```

So now we know. The only thing to figure out now is where the `0.14.0` reporting mistake is happening. If that reports correctly then it should all be fixed. I don't have access to an OSX machine so I can only guess where the fuck-up could be. It'd be prime if someone stepped up to do rest of the detective work.

EDIT: I do note that there doesn't seem to have ever been `0.14.0` Haddock release but there WAS `0.14.0` cabal release.
