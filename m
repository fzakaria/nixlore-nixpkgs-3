From: "WhittlesJr" <WhittlesJr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Octoprint 1.4.0 with Python 3 (WIP; help needed)
Date: Wed, 11 Mar 2020 14:33:55 +0000
Message-ID: <82294.rc391015087@nixpkgs.nixlore.dev>
In-Reply-To: <82294.rc390973338@nixpkgs.nixlore.dev>
References: <82294@nixpkgs.nixlore.dev> <82294.rc390973338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82294#discussion_r391015087
X-GitHub-Login: WhittlesJr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/octoprint/default.nix b/pkgs/applications/misc/octoprint/default.nix
> @@ -33,70 +41,37 @@ let
> [...]
> -        ''-e 's@${e}[<>=]+.*@${e}",@g' \''
> -      ) ignoreVersionConstraints)}
> -      setup.py
> -  '';
> -
>    checkPhase = ''
> -    HOME=$(mktemp -d) nosetests ${lib.optionalString stdenv.isDarwin "--exclude=test_set_external_modification"}
> +    HOME=$(mktemp -d) nosetests --exclude-test=util.test_pip.test_check_setup ${lib.optionalString stdenv.isDarwin "--exclude=test_set_external_modification"}

Just by adding `doCheck = false;` to sentry-sdk? Because that doesn't help for me:

```
Found duplicated packages in closure for dependency 'MarkupSafe':
  MarkupSafe 1.1.1 (/nix/store/qvpsgs0sl3sh3knm5b1ya49x5zlf9v6j-python3-3.7.6/lib/python3.7/site-packages)
  MarkupSafe 1.1.1 (/nix/store/ig1lgbvd518i5yci62mm8hxpsjm9hlvy-python3.7-MarkupSafe-1.1.1/lib/python3.7/site-packages)
 ```
And now this is happening too:
```
Found duplicated packages in closure for dependency 'urllib3':
  urllib3 1.25.8 (/nix/store/qvpsgs0sl3sh3knm5b1ya49x5zlf9v6j-python3-3.7.6/lib/python3.7/site-packages)
  urllib3 1.25.8 (/nix/store/ka86vbis93vyyj3rn494n5yc3ymk9x24-python3.7-urllib3-1.25.8/lib/python3.7/site-packages)
Found duplicated packages in closure for dependency 'six':
  six 1.14.0 (/nix/store/qvpsgs0sl3sh3knm5b1ya49x5zlf9v6j-python3-3.7.6/lib/python3.7/site-packages)
  six 1.14.0 (/nix/store/f2p4y8awg8px77wj2p8x5v8cv4sr7rgw-python3.7-six-1.14.0/lib/python3.7/site-packages)
Found duplicated packages in closure for dependency 'pyparsing':
  pyparsing 2.4.6 (/nix/store/qvpsgs0sl3sh3knm5b1ya49x5zlf9v6j-python3-3.7.6/lib/python3.7/site-packages)
  pyparsing 2.4.6 (/nix/store/kdbxn8yk7v8j36slygdhz59xy1j7s6ii-python3.7-pyparsing-2.4.6/lib/python3.7/site-packages)
Found duplicated packages in closure for dependency 'pyasn1':
  pyasn1 0.4.8 (/nix/store/qvpsgs0sl3sh3knm5b1ya49x5zlf9v6j-python3-3.7.6/lib/python3.7/site-packages)
  pyasn1 0.4.8 (/nix/store/d14dfx619lgcaqcxr16i54j43s259yan-python3.7-pyasn1-0.4.8/lib/python3.7/site-packages)
Found duplicated packages in closure for dependency 'packaging':
  packaging 20.3 (/nix/store/qvpsgs0sl3sh3knm5b1ya49x5zlf9v6j-python3-3.7.6/lib/python3.7/site-packages)
  packaging 20.1 (/nix/store/wrhaln323yi4i9d4s51ky92sj1r2cyky-python3.7-packaging-20.1/lib/python3.7/site-packages)
Found duplicated packages in closure for dependency 'idna':
  idna 2.9 (/nix/store/qvpsgs0sl3sh3knm5b1ya49x5zlf9v6j-python3-3.7.6/lib/python3.7/site-packages)
  idna 2.8 (/nix/store/g38lfy4g4k5g0aaipzrmql9nzrbl3cn7-python3.7-idna-2.8/lib/python3.7/site-packages)
Found duplicated packages in closure for dependency 'certifi':
  certifi 2019.11.28 (/nix/store/qvpsgs0sl3sh3knm5b1ya49x5zlf9v6j-python3-3.7.6/lib/python3.7/site-packages)
  certifi 2019.11.28 (/nix/store/gr6i7d5zbw6x62k7i0vzkfcdff3rqrbb-python3.7-certifi-2019.11.28/lib/python3.7/site-packages)
```
