From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Pipenv fails to create virtualenv outside of `nix-shell`
Date: Tue, 30 Jul 2019 15:45:26 +0000
Message-ID: <48107.c516477364@nixpkgs.nixlore.dev>
In-Reply-To: <48107@nixpkgs.nixlore.dev>
References: <48107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48107#issuecomment-516477364
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rawkode I tried reproducing (using your exact same outputs):
`nix-store -r /nix/store/464wvp9rz43nsv4haxcgyma39ahxzq7n-pipenv-2018.11.26`

And we can see in the wrapper it's not setting `PYTHONPATH`:
```
#! /nix/store/cinw572b38aln37glr0zb8lxwrgaffl4-bash-4.4-p23/bin/bash -e
export PATH='/nix/store/10rqw9cx8x2knwdaxhlyb4drla8v8zzk-python3-3.7.4/bin:/nix/store/464wvp9rz43nsv4haxcgyma39ahxzq7n-pipenv-2018.11.26/bin:/nix/store/qp8hhw1xs5jbr8i9qn1fznwvwckq3mmq-pew-1.1.2/bin:/nix/store/9z9ccnsn7gi3hm9lazpqb6x1i4z7m0cs-python3.7-virtualenv-16.4.1/bin:/nix/store/5kj4i9nkrn66q9jl21m0694aqaz9cw9a-python3.7-setuptools-40.8.0/bin:/nix/store/pzcyq3k69wsl1fkvbm6fgmk49fjzi1gw-python3.7-virtualenv-clone-0.5.1/bin:/nix/store/pxlzvkn8cgdb0vxv6vh4pbi1b2wwgjkn-python3.7-pip-19.0.3/bin:/nix/store/9qgf0kkw9dxraagv1qxmswgiq10gpqv4-python3.7-chardet-3.0.4/bin:/nix/store/3cqajj4nardv4wmschvxgyxr52pq8qv2-python3.7-flake8-3.7.6/bin:/nix/store/pnyz9jmxp68mp5h1ia2imbzq7cfhflnx-python3.7-pyflakes-2.1.0/bin:/nix/store/z5k63j7qnafa5frjh59v1qw6cqp9ck75-python3.7-pycodestyle-2.5.0/bin:/nix/store/nbpa5ahmrcp623g54ik3jm5hq66xvkzd-python3.7-invoke-1.2.0/bin'${PATH:+':'}$PATH
export PYTHONNOUSERSITE='true'
exec -a "$0" "/nix/store/464wvp9rz43nsv4haxcgyma39ahxzq7n-pipenv-2018.11.26/bin/.pipenv-wrapped"  "${extraFlagsArray[@]}" "$@"
```

This is using `pipenv` from latest unstable:
```
#! /nix/store/xfghy8ixrhz3kyy6p724iv3cxji088dx-bash-4.4-p23/bin/bash -e
export PATH='/nix/store/zjzq4qp81z8qnnnchnkycmsq0impw173-python3-3.7.4/bin:/nix/store/f9vy64ijva7gdw33cl37pfdap6p4f6w2-pipenv-2018.11.26/bin:/nix/store/8wjyr5zp9gfshm1hbip4j7ymy171xkcb-python3.7-flake8-3.7.7/bin:/nix/store/fjlamsyrjpbpgr265gk5vzqvqlznb5af-python3.7-setuptools-41.0.1/bin:/nix/store/30l12q8fcv5gkqxlc0a4ryv36h538gyq-python3.7-pyflakes-2.1.1/bin:/nix/store/hdidrxm4fifp1f46plg6sa94kr57ngpm-python3.7-pycodestyle-2.5.0/bin:/nix/store/vad259nyjpvw5hhilhsmby7qn9wwbml0-python3.7-invoke-1.2.0/bin:/nix/store/za67rv5pr4m68inws4k5rnidrp8xapik-python3.7-pip-19.1.1/bin:/nix/store/4q87f34lcqcy88i9h6wf4p6jivi3x68g-python3.7-chardet-3.0.4/bin:/nix/store/sja48s8jvl8di68sp192gjrk7i582npa-python3.7-virtualenv-16.4.3/bin:/nix/store/43zx94pd44z61li5p3i63dsc37b7y9hq-python3.7-virtualenv-clone-0.5.3/bin'${PATH:+':'}$PATH
export PYTHONNOUSERSITE='true'
export PYTHONPATH='.:/nix/store/f9vy64ijva7gdw33cl37pfdap6p4f6w2-pipenv-2018.11.26/lib/python3.7/site-packages:/nix/store/zjzq4qp81z8qnnnchnkycmsq0impw173-python3-3.7.4/lib/python3.7/site-packages:/nix/store/fjlamsyrjpbpgr265gk5vzqvqlznb5af-python3.7-setuptools-41.0.1/lib/python3.7/site-packages:/nix/store/fp9hanzxk5n1la0fh4n6z522acgbrg7m-python3.7-bootstrapped-pip-19.1.1/lib/python3.7/site-packages:/nix/store/8wjyr5zp9gfshm1hbip4j7ymy171xkcb-python3.7-flake8-3.7.7/lib/python3.7/site-packages:/nix/store/qz21wd8r3qh5b2mmsn1wwv1kclm4j3sj-python3.7-entrypoints-0.3/lib/python3.7/site-packages:/nix/store/zjzq4qp81z8qnnnchnkycmsq0impw173-python3-3.7.4/lib/python3.7/site-packages:/nix/store/fjlamsyrjpbpgr265gk5vzqvqlznb5af-python3.7-setuptools-41.0.1/lib/python3.7/site-packages:/nix/store/30l12q8fcv5gkqxlc0a4ryv36h538gyq-python3.7-pyflakes-2.1.1/lib/python3.7/site-packages:/nix/store/hdidrxm4fifp1f46plg6sa94kr57ngpm-python3.7-pycodestyle-2.5.0/lib/python3.7/site-packages:/nix/store/6zbx4bw1injyj4flfnl1l5vpk36h1s7b-python3.7-mccabe-0.6.1/lib/python3.7/site-packages:/nix/store/vad259nyjpvw5hhilhsmby7qn9wwbml0-python3.7-invoke-1.2.0/lib/python3.7/site-packages:/nix/store/k10wzgxgxq1jr7xma68yrznnb6sp3vqy-python3.7-parver-0.2.1/lib/python3.7/site-packages:/nix/store/csxgphv9iwzm4dp4nxvf9r66ikp2fg4m-python3.7-six-1.12.0/lib/python3.7/site-packages:/nix/store/3600fmy3s4ln7zf4j0mnrsza9kmymqmv-python3.7-attrs-18.2.0/lib/python3.7/site-packages:/nix/store/8kriknrig34g0xgfyldmlviqbvrxfk19-python3.7-Arpeggio-1.9.0/lib/python3.7/site-packages:/nix/store/za67rv5pr4m68inws4k5rnidrp8xapik-python3.7-pip-19.1.1/lib/python3.7/site-packages:/nix/store/f6hww5za9pzhz5lqwibds1nwhhz4svkh-python3.7-requests-2.21.0/lib/python3.7/site-packages:/nix/store/avx6j4hr75jy48kwckn0w25sxhn62hhq-python3.7-urllib3-1.24.3/lib/python3.7/site-packages:/nix/store/qmhpx9faak54z75kf5m7db623xhqxw1m-python3.7-asn1crypto-0.24.0/lib/python3.7/site-packages:/nix/store/qy8cwiwqxkdblzldyiwdd5j25kkvdpa7-python3.7-packaging-19.0/lib/python3.7/site-packages:/nix/store/2cy8wlpzchszrckk0az60cp8kf6fdxjv-python3.7-pyparsing-2.3.1/lib/python3.7/site-packages:/nix/store/9inbpkcbj0cllsiaslmbqywz2d4h59dp-python3.7-pycparser-2.19/lib/python3.7/site-packages:/nix/store/f6nhx4jpndbqd76nqlr0bq2xq37kaz3r-python3.7-cffi-1.12.3/lib/python3.7/site-packages:/nix/store/74v4gfyss09wi0xcr4i2z0m6hypgzh6v-python3.7-cryptography-2.7/lib/python3.7/site-packages:/nix/store/p1fg65nhvxnn2dmszzmhaxm9izlzsfl6-python3.7-pyasn1-0.4.5/lib/python3.7/site-packages:/nix/store/axprss18cdljj4kdlbl8nyqga46iy0ii-python3.7-idna-2.8/lib/python3.7/site-packages:/nix/store/l3aflqwcqnzkns44cahipbmcvy2sqhqy-python3.7-pyOpenSSL-19.0.0/lib/python3.7/site-packages:/nix/store/82gynlnk9l6yq4w38z5285rsf3c2i6i7-python3.7-certifi-2019.3.9/lib/python3.7/site-packages:/nix/store/29616690p14c7qljh56iz7z69pc2wvam-python3.7-pysocks-1.6.8/lib/python3.7/site-packages:/nix/store/4q87f34lcqcy88i9h6wf4p6jivi3x68g-python3.7-chardet-3.0.4/lib/python3.7/site-packages:/nix/store/sja48s8jvl8di68sp192gjrk7i582npa-python3.7-virtualenv-16.4.3/lib/python3.7/site-packages:/nix/store/43zx94pd44z61li5p3i63dsc37b7y9hq-python3.7-virtualenv-clone-0.5.3/lib/python3.7/site-packages'
export PIP_IGNORE_INSTALLED='1'
exec -a "$0" "/nix/store/f9vy64ijva7gdw33cl37pfdap6p4f6w2-pipenv-2018.11.26/bin/.pipenv-wrapped"  "${extraFlagsArray[@]}" "$@"
```

I suggest trying to bump your channel, there seems to have been something wrong with python wrappers that's now fixed.
