From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Flatpaks can't be run/installed without org.freedesktop.Accounts interface
Date: Sat, 29 Feb 2020 09:59:40 +0000
Message-ID: <81284.c592928030@nixpkgs.nixlore.dev>
In-Reply-To: <81284@nixpkgs.nixlore.dev>
References: <81284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/81284#issuecomment-592928030
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, right, looking at the code that calls out to the AccountsService bus: https://github.com/flatpak/flatpak/blob/f3b863a187243aa48745f91a79c5e289753ec468/common/flatpak-dir.c#L14884-L14886
```c
  /* Now add the user account locales from AccountsService. If accounts_proxy is
   * not NULL, it means that AccountsService exists */
  accounts_proxy = get_accounts_dbus_proxy ();
  if (accounts_proxy != NULL)
    get_locale_langs_from_accounts_dbus (accounts_proxy, langs);
  g_ptr_array_add (langs, NULL);
```

So it's quite strange that install wouldn't work. Though note that there's flatpaks that depend on accountsservice which might not handle it gracefully, so I guess it's prudent to add it anyway.
