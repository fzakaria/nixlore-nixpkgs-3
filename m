From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Lutris + Wine broken LoL
Date: Sun, 29 Mar 2020 12:41:05 +0000
Message-ID: <83629.c605629964@nixpkgs.nixlore.dev>
In-Reply-To: <83629@nixpkgs.nixlore.dev>
References: <83629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/83629#issuecomment-605629964
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've updated the runner for the game to use 5.0 instead of 4.2 and I get a different variation on the same error:

```
ntlm_auth: /home/asthma/.local/share/lutris/runtime/lib64/libp11-kit.so.0: no version information available (required by /usr/lib/libgnutls.so.30)
ntlm_auth: symbol lookup error: /nix/store/qjxas7v6m2hlvnmpaiy10jz6swdzwa4l-krb5-1.18/lib/libcom_err.so.3: undefined symbol: k5_os_mutex_destroy, version krb5support_0_MIT
2020-03-29 14:40:10,073: Game still running (state: running)
2020-03-29 14:40:10,074: Stopping League of Legends (wine)
TypeError: refresh() takes 1 positional argument but 3 were given
```

PS. After updating the runner I get a couple of different ones about missing symbols as well:

```
/usr/bin/zenity: symbol lookup error: /nix/store/d9aj148cbmh2fkzqhi0ifz1b77nr6hfz-pango-1.44.7/lib/libpango-1.0.so.0: undefined symbol: fribidi_get_par_embedding_levels_ex
/usr/bin/zenity: symbol lookup error: /nix/store/d9aj148cbmh2fkzqhi0ifz1b77nr6hfz-pango-1.44.7/lib/libpango-1.0.so.0: undefined symbol: fribidi_get_par_embedding_levels_ex
```
