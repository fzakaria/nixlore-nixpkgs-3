From: "edwtjo" <edwtjo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add asynk
Date: Fri, 23 Jan 2015 11:05:14 +0000
Message-ID: <5898.c71178583@nixpkgs.nixlore.dev>
In-Reply-To: <5898@nixpkgs.nixlore.dev>
References: <5898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5898#issuecomment-71178583
X-GitHub-Login: edwtjo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it is good for merge but I would like your feedback whether the following behaviour is intended:
```
./result/bin/asynk.py       
Applying base config from file /nix/store/998iwllh4vakhd3pwx083xk053z3qjbr-ASynK-1.1.0/config/config_v6.json...
Applying base config from file /nix/store/998iwllh4vakhd3pwx083xk053z3qjbr-ASynK-1.1.0/config/config_v6.json...done
Applying user customizations from file /home/edwtjo/.asynk/config.py...
Applying user customizations from file /home/edwtjo/.asynk/config.py...done
[11:58:19.951     INFO] Debug logging to file: /home/edwtjo/.asynk/logs/asynk_logs.2015-01-23.11-58-19.951371
Traceback (most recent call last):
  File "/nix/store/998iwllh4vakhd3pwx083xk053z3qjbr-ASynK-1.1.0/bin/.asynk.py-wrapped", line 1082, in <module>
    main()
  File "/nix/store/998iwllh4vakhd3pwx083xk053z3qjbr-ASynK-1.1.0/bin/.asynk.py-wrapped", line 80, in main
    asynk.dispatch()
  File "/nix/store/998iwllh4vakhd3pwx083xk053z3qjbr-ASynK-1.1.0/bin/.asynk.py-wrapped", line 490, in dispatch
    if not self.is_dry_run():
  File "/nix/store/998iwllh4vakhd3pwx083xk053z3qjbr-ASynK-1.1.0/bin/.asynk.py-wrapped", line 879, in is_dry_run
    return self._get_att('dry_run')
  File "/nix/store/998iwllh4vakhd3pwx083xk053z3qjbr-ASynK-1.1.0/bin/.asynk.py-wrapped", line 834, in _get_att
    return self.atts[att]
KeyError: 'dry_run'

```
This builds and runs locally.
