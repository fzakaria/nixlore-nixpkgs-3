From: "rvolosatovs" <rvolosatovs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Spotify is broken
Date: Fri, 20 Apr 2018 08:38:17 +0000
Message-ID: <39208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39208
X-GitHub-Login: rvolosatovs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Spotify in 18.03 channel fails with:
```log
$ spotify
/home/rvolosatovs/.nix-profile/bin/spotify: /nix/store/phvca4sgam9a5lf5z4wviqwvlcwq6lk8-curl-7.59.0/lib/libcurl-gnutls.so.4: no version information available (required by /home/rvolosatovs/.nix-profile/bin/spotify)
/nix/store/4535qsyqvx141wvch8626i6m5qibkim8-spotify-1.0.77.338.g758ebd78-41/share/spotify/.spotify-wrapped: /nix/store/phvca4sgam9a5lf5z4wviqwvlcwq6lk8-curl-7.59.0/lib/libcurl-gnutls.so.4: no version information available (required by /nix/store/4535qsyqvx141wvch8626i6m5qibkim8-spotify-1.0.77.338.g758ebd78-41/share/spotify/.spotify-wrapped)
/proc/self/exe: /nix/store/phvca4sgam9a5lf5z4wviqwvlcwq6lk8-curl-7.59.0/lib/libcurl-gnutls.so.4: no version information available (required by /proc/self/exe)
Fontconfig warning: "/etc/fonts/fonts.conf", line 146: blank doesn't take any effect anymore. please remove it from your fonts.conf
terminate called after throwing an instance of 'boost::exception_detail::clone_impl<boost::exception_detail::error_info_injector<boost::system::system_error> >'
  what():  set_option: Cannot assign requested address
[1]    10545            spotify
```
Seems to be caused by https://github.com/NixOS/nixpkgs/pull/38874

### Steps to reproduce
Install Spotify from `channels/release-18.03`.
`$ spotify`

## Technical details
```log
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.34, NixOS, 18.03.132021.c0c5571ec1a (Impala)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0`
 - channels(root): `"nixos-18.03, nixpkgs-18.09pre137243.31effc1d7d5"`
 - channels(rvolosatovs): `""`
 - nixpkgs: `/nix/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/39208
