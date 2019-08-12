From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Flatpak updates
Date: Mon, 12 Aug 2019 21:13:11 +0000
Message-ID: <65291.c520597677@nixpkgs.nixlore.dev>
In-Reply-To: <65291@nixpkgs.nixlore.dev>
References: <65291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65291#issuecomment-520597677
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now only `flatpak/test-extensions.sh.test` seems to be failing:


```
machine: must succeed: env FLATPAK_TESTS_DEBUG=1 gnome-desktop-testing-runner -d '/nix/store/dbk0crsrbwi5l75hsnc2047bq94q0x0m-flatpak-1.4.2-installedTests/share' --timeout 3600 flatpak/test-extensions.sh.test 2>&1
machine# [   21.018802] systemd[1]: NetworkManager-dispatcher.service: Succeeded.
machine# [   23.005946] gnome-desktop-testing-runner[874]: Executing: flatpak/test-extensions.sh.test
machine# [   28.006748] gnome-desktop-testing-runner[874]: Executing: flatpak/test-extensions.sh.test
machine# [   29.987314] gnome-desktop-testing-runner[874]: FAIL: flatpak/test-extensions.sh.test (Child process exited with code 1)
machine# [   30.016190] gnome-desktop-testing-runner[874]: SUMMARY: total=1; passed=0; skipped=0; failed=1; user=0.4s; system=1.9s; maxrss=16428
machine: exit status 2
machine: output: Running test: flatpak/test-extensions.sh.test
++ test -n ''
++ test -n ''
++ CMD_PREFIX=
++ export MALLOC_CHECK_=3
++ MALLOC_CHECK_=3
++ export MALLOC_PERTURB_=173
++ MALLOC_PERTURB_=173
+++ mktemp -d /tmp/test-flatpak-XXXXXX
++ TEST_DATA_DIR=/tmp/test-flatpak-JBDUYH
++ mkdir -p /tmp/test-flatpak-JBDUYH/home
++ mkdir -p /tmp/test-flatpak-JBDUYH/runtime
++ mkdir -p /tmp/test-flatpak-JBDUYH/system
++ mkdir -p /tmp/test-flatpak-JBDUYH/config
++ export FLATPAK_SYSTEM_DIR=/tmp/test-flatpak-JBDUYH/system
++ FLATPAK_SYSTEM_DIR=/tmp/test-flatpak-JBDUYH/system
++ export FLATPAK_SYSTEM_CACHE_DIR=/tmp/test-flatpak-JBDUYH/system-cache
++ FLATPAK_SYSTEM_CACHE_DIR=/tmp/test-flatpak-JBDUYH/system-cache
++ export FLATPAK_SYSTEM_HELPER_ON_SESSION=1
++ FLATPAK_SYSTEM_HELPER_ON_SESSION=1
++ export FLATPAK_CONFIG_DIR=/tmp/test-flatpak-JBDUYH/config
++ FLATPAK_CONFIG_DIR=/tmp/test-flatpak-JBDUYH/config
++ export FLATPAK_FANCY_OUTPUT=0
++ FLATPAK_FANCY_OUTPUT=0
++ export HOME=/tmp/test-flatpak-JBDUYH/home
++ HOME=/tmp/test-flatpak-JBDUYH/home
++ export XDG_CACHE_HOME=/tmp/test-flatpak-JBDUYH/home/cache
++ XDG_CACHE_HOME=/tmp/test-flatpak-JBDUYH/home/cache
++ export XDG_CONFIG_HOME=/tmp/test-flatpak-JBDUYH/home/config
++ XDG_CONFIG_HOME=/tmp/test-flatpak-JBDUYH/home/config
++ export XDG_DATA_HOME=/tmp/test-flatpak-JBDUYH/home/share
++ XDG_DATA_HOME=/tmp/test-flatpak-JBDUYH/home/share
++ export XDG_RUNTIME_DIR=/tmp/test-flatpak-JBDUYH/runtime
++ XDG_RUNTIME_DIR=/tmp/test-flatpak-JBDUYH/runtime
++ export USERDIR=/tmp/test-flatpak-JBDUYH/home/share/flatpak
++ USERDIR=/tmp/test-flatpak-JBDUYH/home/share/flatpak
++ export SYSTEMDIR=/tmp/test-flatpak-JBDUYH/system
++ SYSTEMDIR=/tmp/test-flatpak-JBDUYH/system
+++ flatpak --default-arch
++ export ARCH=x86_64
++ ARCH=x86_64
++ '[' x == xyes ']'
++ export FL_DIR=/tmp/test-flatpak-JBDUYH/home/share/flatpak
++ FL_DIR=/tmp/test-flatpak-JBDUYH/home/share/flatpak
++ export U=--user
++ U=--user
++ export INVERT_U=--system
++ INVERT_U=--system
++ '[' x == xyes ']'
++ export 'FLATPAK= flatpak'
++ FLATPAK=' flatpak'
++ export FL_GPG_HOMEDIR=/tmp/test-flatpak-JBDUYH/gpghome
++ FL_GPG_HOMEDIR=/tmp/test-flatpak-JBDUYH/gpghome
++ export FL_GPG_HOMEDIR2=/tmp/test-flatpak-JBDUYH/gpghome2
++ FL_GPG_HOMEDIR2=/tmp/test-flatpak-JBDUYH/gpghome2
++ mkdir -p /tmp/test-flatpak-JBDUYH/gpghome
++ mkdir -p /tmp/test-flatpak-JBDUYH/gpghome2
+++ dirname /nix/store/dbk0crsrbwi5l75hsnc2047bq94q0x0m-flatpak-1.4.2-installedTests/libexec/installed-tests/flatpak/test-extensions.sh
++ cp /nix/store/dbk0crsrbwi5l75hsnc2047bq94q0x0m-flatpak-1.4.2-installedTests/libexec/installed-tests/flatpak/test-keyring/pubring.gpg /nix/store/dbk0crsrbwi5l75hsnc2047bq94q0x0m-flatpak-1.4.2-installedTests/libexec/installed-tests/flatpak/test-keyring/secring.gpg /tmp/test-flatpak-JBDUYH/gpghome/
+++ dirname /nix/store/dbk0crsrbwi5l75hsnc2047bq94q0x0m-flatpak-1.4.2-installedTests/libexec/installed-tests/flatpak/test-extensions.sh
++ cp /nix/store/dbk0crsrbwi5l75hsnc2047bq94q0x0m-flatpak-1.4.2-installedTests/libexec/installed-tests/flatpak/test-keyring2/pubring.gpg /nix/store/dbk0crsrbwi5l75hsnc2047bq94q0x0m-flatpak-1.4.2-installedTests/libexec/installed-tests/flatpak/test-keyring2/secring.gpg /tmp/test-flatpak-JBDUYH/gpghome2/
++ export FL_GPG_ID=7B0961FD
++ FL_GPG_ID=7B0961FD
++ export FL_GPG_ID2=B2314EFC
++ FL_GPG_ID2=B2314EFC
++ export 'FL_GPGARGS=--gpg-homedir=/tmp/test-flatpak-JBDUYH/gpghome --gpg-sign=7B0961FD'
++ FL_GPGARGS='--gpg-homedir=/tmp/test-flatpak-JBDUYH/gpghome --gpg-sign=7B0961FD'
++ export 'FL_GPGARGS2=--gpg-homedir=/tmp/test-flatpak-JBDUYH/gpghome2 --gpg-sign=B2314EFC'
++ FL_GPGARGS2='--gpg-homedir=/tmp/test-flatpak-JBDUYH/gpghome2 --gpg-sign=B2314EFC'
++ export FL_GPG_BASE64=mQENBFbPBvoBCADWbz5O+XzuyN+dDExK81pci+gIzBNWB+7SsN0EgoJppKgwBCX+Bd6ERe9Yz0nJbJB/tjazRp7MnnoPnh6fXnhIbHA766/Eciy4sL5X8laqDmWmROCqCe79QZH/w6vYTKsDmoLQrw9eKRP1ilCvECNGcVdhIyfTDlNrU//uy5U4h2PVUz1/Al87lvaJnrj5423m5GnX+qpEG8mmpmcw52lvXNPuC95ykylPQJjI0WnOuaTcxzRhm5eHPkqKQ+nPIS+66iw1SFdobYuye/vg/rDiyp8uyQkh7FWXnzHxz4J8ovesnrCM7pKI4VEHCnZ4/sj2v9E3l0wJlqZxLTULaV3lABEBAAG0D1hkZy1hcHAgdGVzdGluZ4kBOAQTAQIAIgUCVs8G+gIbAwYLCQgHAwIGFQgCCQoLBBYCAwECHgECF4AACgkQE4sx4HsJYf2DiAf7BQ8anU3CgYpJjuO2rT8jQPO0jGRCNaPyaeAcBx8IjFkjf8daKMPCAt6gQioEpC8OhDig86Bl5piYOB7L7JSB53mgUrADJXhgC/dG4soCt7/U4wW30MseXdlXSOqHGApblF/bIs4B30OBGReBj3DcWIqyb48GraSKlPlaCpkZFySNEAcGUCeCqbbygxCQAM8MDq9FgVRk5oVrE/nAUm6oScEBhseoB7+CaHaRTmLoe/SBs0z2AJ7alIH1Sv4X3mQXpfsAIcWf3Zu2MZydF/Vuh8vTMROwPYtOVEtGxZvEBN3h5uc88dHSk928maqsop9T6oEwM43mBKCOu1gdAOw4OLkBDQRWzwb6AQgAx/XuEaQvdI3J2YYmOE6RY0jJZXLauXH46cJR4q70mlDev/OqYKTSLlo4q06D4ozCwzTYflppDak7kmjWMN224/u1koqFOtF76LsglAeLaQmweWmX0ecbPrzFYaX30kaQAqQ9Wk0PRe0+arRzWDWfUv3qX3y1decKUrBCuEC6WvVVwooWs+zX0cUBS8CROhazTjvXFAz36mhK0u+B3WCBlK+T2tIPOjLjlYgzYARw+X7/J6B3C798r2Hw/yXqCDcKLrq7WWUB33kv3buuG2G6LUamctdD8IsTBxi+nIjAvQITFqq4cPbbXAJGaAnWGuLOddQ9e/GhCOI4JjopRnnjOwARAQABiQEfBBgBAgAJBQJWzwb6AhsMAAoJEBOLMeB7CWH9TC8H/A6oreCxeiL8DPOWN29OaQ5sEw7Dg7bnLSZLu8aREgwfCiFSv0numOABjn/G89Y5M6NiEXFZZhUa+SXOALiBLUy98O84lyp9hlP9qGbWRgBXwe5vOAJERqtoUwR5bygpAw5Nc4y3wddPC4vH7upJ8ftU/eEFtPdI0cKrrAZDFdhXFp3RxdCC6fD62wbofE0mo1Ea1iD3xqVh2t7jfWN1RhMV308htHRGkkmWcEbbvHqugwL6dWZEvQmLYi6/7tQyA1KdG4AZksBP/MBi3t2hthRqQx1v52JwdCaZNuItuEe5rWXhfvoGxPoqYZt9ZPjna6yJfcfJwPbMfjNwX2LR4p4=
++ FL_GPG_BASE64=mQENBFbPBvoBCADWbz5O+XzuyN+dDExK81pci+gIzBNWB+7SsN0EgoJppKgwBCX+Bd6ERe9Yz0nJbJB/tjazRp7MnnoPnh6fXnhIbHA766/Eciy4sL5X8laqDmWmROCqCe79QZH/w6vYTKsDmoLQrw9eKRP1ilCvECNGcVdhIyfTDlNrU//uy5U4h2PVUz1/Al87lvaJnrj5423m5GnX+qpEG8mmpmcw52lvXNPuC95ykylPQJjI0WnOuaTcxzRhm5eHPkqKQ+nPIS+66iw1SFdobYuye/vg/rDiyp8uyQkh7FWXnzHxz4J8ovesnrCM7pKI4VEHCnZ4/sj2v9E3l0wJlqZxLTULaV3lABEBAAG0D1hkZy1hcHAgdGVzdGluZ4kBOAQTAQIAIgUCVs8G+gIbAwYLCQgHAwIGFQgCCQoLBBYCAwECHgECF4AACgkQE4sx4HsJYf2DiAf7BQ8anU3CgYpJjuO2rT8jQPO0jGRCNaPyaeAcBx8IjFkjf8daKMPCAt6gQioEpC8OhDig86Bl5piYOB7L7JSB53mgUrADJXhgC/dG4soCt7/U4wW30MseXdlXSOqHGApblF/bIs4B30OBGReBj3DcWIqyb48GraSKlPlaCpkZFySNEAcGUCeCqbbygxCQAM8MDq9FgVRk5oVrE/nAUm6oScEBhseoB7+CaHaRTmLoe/SBs0z2AJ7alIH1Sv4X3mQXpfsAIcWf3Zu2MZydF/Vuh8vTMROwPYtOVEtGxZvEBN3h5uc88dHSk928maqsop9T6oEwM43mBKCOu1gdAOw4OLkBDQRWzwb6AQgAx/XuEaQvdI3J2YYmOE6RY0jJZXLauXH46cJR4q70mlDev/OqYKTSLlo4q06D4ozCwzTYflppDak7kmjWMN224/u1koqFOtF76LsglAeLaQmweWmX0ecbPrzFYaX30kaQAqQ9Wk0PRe0+arRzWDWfUv3qX3y1decKUrBCuEC6WvVVwooWs+zX0cUBS8CROhazTjvXFAz36mhK0u+B3WCBlK+T2tIPOjLjlYgzYARw+X7/J6B3C798r2Hw/yXqCDcKLrq7WWUB33kv3buuG2G6LUamctdD8IsTBxi+nIjAvQITFqq4cPbbXAJGaAnWGuLOddQ9e/GhCOI4JjopRnnjOwARAQABiQEfBBgBAgAJBQJWzwb6AhsMAAoJEBOLMeB7CWH9TC8H/A6oreCxeiL8DPOWN29OaQ5sEw7Dg7bnLSZLu8aREgwfCiFSv0numOABjn/G89Y5M6NiEXFZZhUa+SXOALiBLUy98O84lyp9hlP9qGbWRgBXwe5vOAJERqtoUwR5bygpAw5Nc4y3wddPC4vH7upJ8ftU/eEFtPdI0cKrrAZDFdhXFp3RxdCC6fD62wbofE0mo1Ea1iD3xqVh2t7jfWN1RhMV308htHRGkkmWcEbbvHqugwL6dWZEvQmLYi6/7tQyA1KdG4AZksBP/MBi3t2hthRqQx1v52JwdCaZNuItuEe5rWXhfvoGxPoqYZt9ZPjna6yJfcfJwPbMfjNwX2LR4p4=
++ export FL_GPG_BASE642=mQENBFkSyx4BCACq/8XFcF+NTpJKfoo8F6YyR8RQXww6kCV47zN78Dt7aCh43WSYLRUBRt1tW5MRT8R60pwCsGvKnFiNS2Vqe4T1IW4mDnFMZIZJXdNVwKUqVBPL/jzkIDnQ9NXtuPNH0qET6VhYnb9aykLo/MiBmx6q+4MvYd/qwiN8kstRifRIxjjZx6wsg+muY6yx9fZKxlgvhc3nsrl3oyDo7/+V+b3heYLtMCQFwlHRKz3Yf2X9H0aUSbDYcgTy6w3q94HVNCpJSqeiR+kBG175BQYKR2l7WYdaVPFf5LMEvAJh0SGnqu77X+8TYYRQiiBB5fYjGOeHfOh6uH5GAJRQymVIJwy/ABEBAAG0KkZsYXRwYWsgKFRlc3Qga2V5IDIpIDxmbGF0cGFrQGZsYXRwYWsub3JnPokBOAQTAQIAIgUCWRLLHgIbAwYLCQgHAwIGFQgCCQoLBBYCAwECHgECF4AACgkQdZ9f0LIxTvyeUQf/euAZpipXBkGWxeW4G10r1QRi2tZAWNeLpy8SB17eo9E6yB61SdH80jALborVs/plnZzKcFf+nLvjCn51FLMh6QPL3S+079WHsed//qtUWfbJ85hLevfCMTZMLktUmqwwUh238WW/gKtbUjYOqr1IZSMBoMiQtc0iOVBP7HUdhYigxTKvs/MBEGHANeQkY07ZnX9oFXElOo+EIPAHScwEOSwEVrXUVHpQODzIfjOoPUHWAZtM1yJT+iWmVHe4HtU8CyBnPyUcnTmTWKr92QmgfWkb1T7ugT5gXt/6ZlYAaZGnr9yNuSk3MMhDMOyldtJBM5Zl8eScE9KBf7pRJoxnMLkBDQRZEsseAQgAvA29IyiJpB+jUHj3MOyVyTBOmvLme+0Ndhpt/mTh+swchJUvzb0IzQS9Le5yVAvn+ppAtDCMb+bV4Xh5zrbiH0Hu0qwK4Qk+KcIKRE8ImDiUM8NFE2SZoomZSsgZ1NBWbAdEyVpkBfrt3Dd8FssMrwPF6kqo02TZr7Pxng+BEHUZT6jPCxueqyXyv2cLbQMe1H0U7klsxPmnnIYUqdwOmPxUspVEYP9oJb5y123mx0yj5JuYdZMjWbP3cRLox1RKIlFWgQqOn2yJiEoWzpqdbtb7sE3ggnbZKJED0ZxUZIakjnyMhX+GAEA8ZMZ6+HfDt1iHV8qHcYiLW5A3AQTxZwARAQABiQEfBBgBAgAJBQJZEsseAhsMAAoJEHWfX9CyMU78Ns4IAJRQ5UJ9KkeZClHm1EjYlgsAq1UJr9wgbyBFKTEkGZ/CAvVmgg+BUXcN/SPAkELbEAOJZTyv8C5cuJC49iFHOxUbRZXZ5eN2SvhZzl+5gep2uHwVLdqRIxFDTHbLWnmtHxPeU7IRA9u86q3wV1N0pD7kreNN7BWKY3/tI33hY2/XVVFy0MN5sutPn+lVK66MqAHqtode5xqqz9Z8LmS7LlqokQkAytcGd6Xqsx99NTk8kk3bnk9HWsAvDO8tRZroeseKeRNmbhGvCNUxPSB6bpYBJLvQtjA9ZVv6sNm0E+SuiXKizZkBGO5AH50pDoy0+MCGoOhwwXeY5+1kZAOzkMI=
++ FL_GPG_BASE642=mQENBFkSyx4BCACq/8XFcF+NTpJKfoo8F6YyR8RQXww6kCV47zN78Dt7aCh43WSYLRUBRt1tW5MRT8R60pwCsGvKnFiNS2Vqe4T1IW4mDnFMZIZJXdNVwKUqVBPL/jzkIDnQ9NXtuPNH0qET6VhYnb9aykLo/MiBmx6q+4MvYd/qwiN8kstRifRIxjjZx6wsg+muY6yx9fZKxlgvhc3nsrl3oyDo7/+V+b3heYLtMCQFwlHRKz3Yf2X9H0aUSbDYcgTy6w3q94HVNCpJSqeiR+kBG175BQYKR2l7WYdaVPFf5LMEvAJh0SGnqu77X+8TYYRQiiBB5fYjGOeHfOh6uH5GAJRQymVIJwy/ABEBAAG0KkZsYXRwYWsgKFRlc3Qga2V5IDIpIDxmbGF0cGFrQGZsYXRwYWsub3JnPokBOAQTAQIAIgUCWRLLHgIbAwYLCQgHAwIGFQgCCQoLBBYCAwECHgECF4AACgkQdZ9f0LIxTvyeUQf/euAZpipXBkGWxeW4G10r1QRi2tZAWNeLpy8SB17eo9E6yB61SdH80jALborVs/plnZzKcFf+nLvjCn51FLMh6QPL3S+079WHsed//qtUWfbJ85hLevfCMTZMLktUmqwwUh238WW/gKtbUjYOqr1IZSMBoMiQtc0iOVBP7HUdhYigxTKvs/MBEGHANeQkY07ZnX9oFXElOo+EIPAHScwEOSwEVrXUVHpQODzIfjOoPUHWAZtM1yJT+iWmVHe4HtU8CyBnPyUcnTmTWKr92QmgfWkb1T7ugT5gXt/6ZlYAaZGnr9yNuSk3MMhDMOyldtJBM5Zl8eScE9KBf7pRJoxnMLkBDQRZEsseAQgAvA29IyiJpB+jUHj3MOyVyTBOmvLme+0Ndhpt/mTh+swchJUvzb0IzQS9Le5yVAvn+ppAtDCMb+bV4Xh5zrbiH0Hu0qwK4Qk+KcIKRE8ImDiUM8NFE2SZoomZSsgZ1NBWbAdEyVpkBfrt3Dd8FssMrwPF6kqo02TZr7Pxng+BEHUZT6jPCxueqyXyv2cLbQMe1H0U7klsxPmnnIYUqdwOmPxUspVEYP9oJb5y123mx0yj5JuYdZMjWbP3cRLox1RKIlFWgQqOn2yJiEoWzpqdbtb7sE3ggnbZKJED0ZxUZIakjnyMhX+GAEA8ZMZ6+HfDt1iHV8qHcYiLW5A3AQTxZwARAQABiQEfBBgBAgAJBQJZEsseAhsMAAoJEHWfX9CyMU78Ns4IAJRQ5UJ9KkeZClHm1EjYlgsAq1UJr9wgbyBFKTEkGZ/CAvVmgg+BUXcN/SPAkELbEAOJZTyv8C5cuJC49iFHOxUbRZXZ5eN2SvhZzl+5gep2uHwVLdqRIxFDTHbLWnmtHxPeU7IRA9u86q3wV1N0pD7kreNN7BWKY3/tI33hY2/XVVFy0MN5sutPn+lVK66MqAHqtode5xqqz9Z8LmS7LlqokQkAytcGd6Xqsx99NTk8kk3bnk9HWsAvDO8tRZroeseKeRNmbhGvCNUxPSB6bpYBJLvQtjA9ZVv6sNm0E+SuiXKizZkBGO5AH50pDoy0+MCGoOhwwXeY5+1kZAOzkMI=
++ _flatpak_bwrap_works=
++ '[' -z '' ']'
++ _flatpak_bwrap_works=true
++ sed s#@testdir@#/nix/store/dbk0crsrbwi5l75hsnc2047bq94q0x0m-flatpak-1.4.2-installedTests/libexec/installed-tests/flatpak# /nix/store/dbk0crsrbwi5l75hsnc2047bq94q0x0m-flatpak-1.4.2-installedTests/libexec/installed-tests/flatpak/session.conf.in
++ dbus-daemon --fork --config-file=session.conf --print-address=3 --print-pid=4
+++ cat dbus-session-bus-address
++ export DBUS_SESSION_BUS_ADDRESS=unix:abstract=/tmp/dbus-vGvuQOwqHW,guid=5450f0fcc69773b3e08235935d51d619
++ DBUS_SESSION_BUS_ADDRESS=unix:abstract=/tmp/dbus-vGvuQOwqHW,guid=5450f0fcc69773b3e08235935d51d619
+++ cat dbus-session-bus-pid
++ DBUS_SESSION_BUS_PID=899
++ /nix/store/k8lhqzpaaymshchz8ky3z4653h4kln9d-coreutils-8.31/bin/kill -0 899
++ trap cleanup EXIT
+ skip_without_bwrap
+ true
+ return 0
+ echo 1..2
1..2
+ mkdir -p repos
+ ostree init --repo=repos/test --mode=archive-z2
++ dirname /nix/store/dbk0crsrbwi5l75hsnc2047bq94q0x0m-flatpak-1.4.2-installedTests/libexec/installed-tests/flatpak/test-extensions.sh
+ . /nix/store/dbk0crsrbwi5l75hsnc2047bq94q0x0m-flatpak-1.4.2-installedTests/libexec/installed-tests/flatpak/make-test-runtime.sh repos/test org.test.Platform master '' bash ls cat echo readlink
++ set -e
++ set +x
ln: failed to create symbolic link '/tmp/tmp.y1ToYiWp1c/usr/bin/bash': File exists
gpg-connect-agent: no running gpg-agent - starting '/nix/store/j026d9911bzawfwr8w71bj471h452f47-gnupg-2.2.17/bin/gpg-agent'
gpg-connect-agent: waiting for the agent to come up ... (5s)
gpg-connect-agent: connection to agent established
OK closing connection
fusermount: failed to unmount /tmp/test-flatpak-JBDUYH/runtime/doc: No such file or directory
FAIL: flatpak/test-extensions.sh.test (Child process exited with code 1)
(12.05 seconds)
error: command `env FLATPAK_TESTS_DEBUG=1 gnome-desktop-testing-runner -d '/nix/store/dbk0crsrbwi5l75hsnc2047bq94q0x0m-flatpak-1.4.2-installedTests/share' --timeout 3600 flatpak/test-extensions.sh.test 2>&1' did not succeed (exit code 2)
(31.45 seconds)
command `env FLATPAK_TESTS_DEBUG=1 gnome-desktop-testing-runner -d '/nix/store/dbk0crsrbwi5l75hsnc2047bq94q0x0m-flatpak-1.4.2-installedTests/share' --timeout 3600 flatpak/test-extensions.sh.test 2>&1' did not succeed (exit code 2)

```
