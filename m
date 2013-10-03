From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Re-implement python-wrapper with buildEnv.
Date: Thu, 03 Oct 2013 19:15:20 +0000
Message-ID: <834.c25649472@nixpkgs.nixlore.dev>
In-Reply-To: <834@nixpkgs.nixlore.dev>
References: <834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/834#issuecomment-25649472
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@shlevy, `pythonFull` seems to work fine for me:

```
$ nix-env -iA pythonFull
installing `python-2.7.5-wrapper'
these derivations will be built:
  /nix/store/qpn4rfldxz1inkdm0m0q0vyl6cjy05mf-python-2.7.5-wrapper.drv
building path(s) `/nix/store/bcsp31d6n4sg1a4iplf38wkj5gw04xcd-python-2.7.5-wrapper'
building /nix/store/bcsp31d6n4sg1a4iplf38wkj5gw04xcd-python-2.7.5-wrapper
created 683 symlinks in user environment
2to3 --> /nix/store/bcsp31d6n4sg1a4iplf38wkj5gw04xcd-python-2.7.5-wrapper/bin/2to3
idle --> /nix/store/bcsp31d6n4sg1a4iplf38wkj5gw04xcd-python-2.7.5-wrapper/bin/idle
pdb --> /nix/store/bcsp31d6n4sg1a4iplf38wkj5gw04xcd-python-2.7.5-wrapper/bin/pdb
pdb2.7 --> /nix/store/bcsp31d6n4sg1a4iplf38wkj5gw04xcd-python-2.7.5-wrapper/bin/pdb2.7
pydoc --> /nix/store/bcsp31d6n4sg1a4iplf38wkj5gw04xcd-python-2.7.5-wrapper/bin/pydoc
python --> /nix/store/bcsp31d6n4sg1a4iplf38wkj5gw04xcd-python-2.7.5-wrapper/bin/python
python-config --> /nix/store/bcsp31d6n4sg1a4iplf38wkj5gw04xcd-python-2.7.5-wrapper/bin/python-config
python2 --> /nix/store/bcsp31d6n4sg1a4iplf38wkj5gw04xcd-python-2.7.5-wrapper/bin/python2
python2-config --> /nix/store/bcsp31d6n4sg1a4iplf38wkj5gw04xcd-python-2.7.5-wrapper/bin/python2-config
python2.7 --> /nix/store/bcsp31d6n4sg1a4iplf38wkj5gw04xcd-python-2.7.5-wrapper/bin/python2.7
python2.7-config --> /nix/store/bcsp31d6n4sg1a4iplf38wkj5gw04xcd-python-2.7.5-wrapper/bin/python2.7-config
smtpd.py --> /nix/store/bcsp31d6n4sg1a4iplf38wkj5gw04xcd-python-2.7.5-wrapper/bin/smtpd.py
building path(s) `/nix/store/plsdxfcldnjnzx4f22nh557zh9ai4gvy-user-environment'
created 4 symlinks in user environment
```

You are right, though, that there might be a problem with `python26Full`. I'm not sure yet what's causing it. I'll take a look ...
