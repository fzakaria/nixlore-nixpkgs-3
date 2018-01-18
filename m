From: "coretemp" <coretemp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Oracle JDK 8 gets upgraded to Oracle JDK 9 on `nix-env -u`
Date: Thu, 18 Jan 2018 13:52:03 +0000
Message-ID: <34005.c358652121@nixpkgs.nixlore.dev>
In-Reply-To: <34005@nixpkgs.nixlore.dev>
References: <34005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34005#issuecomment-358652121
X-GitHub-Login: coretemp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does this help?

```
If there are multiple derivations matching a name in args that have
           the same name (e.g., gcc-3.3.6 and gcc-4.1.1), then the derivation
           with the highest priority is used. A derivation can define a
           priority by declaring the meta.priority attribute. This attribute
           should be a number, with a higher value denoting a lower priority.
           The default priority is 0.
```

and 

```
     The upgrade operation creates a new user environment, based on the
       current generation of the active profile, in which all store paths are
       replaced for which there are newer versions in the set of paths
       described by args. Paths for which there are no newer versions are left
       untouched; this is not an error. It is also not an error if an element
       of args matches no installed derivations.
```
As for how to make upgrades only upgrade within the same major version, which is the behavior you seem to want to have, I don't know.
