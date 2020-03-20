From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Gnome 3.36
Date: Fri, 20 Mar 2020 02:00:42 +0000
Message-ID: <81626.c601494939@nixpkgs.nixlore.dev>
In-Reply-To: <81626@nixpkgs.nixlore.dev>
References: <81626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81626#issuecomment-601494939
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Started running it on my live system. The telepathy-mc patch appears to be necessary:

```
Mar 20 02:49:10 kaiser .mission-contro[1810]: g_param_spec_internal: assertion 'is_valid_property_name (name)' failed
Mar 20 02:49:10 kaiser .mission-contro[1810]: validate_pspec_to_install: assertion 'G_IS_PARAM_SPEC (pspec)' failed
Mar 20 02:49:10 kaiser dbus-daemon[884]: [system] Activating via systemd: service name='org.freedesktop.UDisks2' unit='udisks2.service' requested by ':1.89' (uid=1000 pid=1811 comm="/nix/store/29h3lwk4zmmsqaqs5>
Mar 20 02:49:10 kaiser .mission-contro[1810]: g_object_new_is_valid_property: object class 'McdAccount' has no property named 'connectivity-monitor'
Mar 20 02:49:10 kaiser dbus-daemon[1642]: [session uid=1000 pid=1642] Successfully activated service 'org.freedesktop.Telepathy.AccountManager'
Mar 20 02:49:10 kaiser .mission-contro[1810]: object McdAccount 0xb4e1d0 finalized while still in-construction
Mar 20 02:49:10 kaiser .mission-contro[1810]: Custom constructor for class McdAccount returned NULL (which is invalid). Please use GInitable instead.
Mar 20 02:49:10 kaiser .mission-contro[1810]: _mcd_account_manager_setup: account idle/irc/jtojnar1 failed to instantiate
Mar 20 02:49:10 kaiser .mission-contro[1810]: g_object_new_is_valid_property: object class 'McdAccount' has no property named 'connectivity-monitor'
Mar 20 02:49:10 kaiser .mission-contro[1810]: object McdAccount 0xb4e330 finalized while still in-construction
Mar 20 02:49:10 kaiser .mission-contro[1810]: Custom constructor for class McdAccount returned NULL (which is invalid). Please use GInitable instead.
Mar 20 02:49:10 kaiser .mission-contro[1810]: _mcd_account_manager_setup: account idle/irc/jtojnar3 failed to instantiate
Mar 20 02:49:10 kaiser .mission-contro[1810]: g_object_new_is_valid_property: object class 'McdAccount' has no property named 'connectivity-monitor'
Mar 20 02:49:10 kaiser .mission-contro[1810]: object McdAccount 0xb4e490 finalized while still in-construction
Mar 20 02:49:10 kaiser .mission-contro[1810]: Custom constructor for class McdAccount returned NULL (which is invalid). Please use GInitable instead.
Mar 20 02:49:10 kaiser .mission-contro[1810]: _mcd_account_manager_setup: account idle/irc/jtojnar0 failed to instantiate
Mar 20 02:49:10 kaiser .mission-contro[1810]: g_object_new_is_valid_property: object class 'McdAccount' has no property named 'connectivity-monitor'
Mar 20 02:49:10 kaiser .mission-contro[1810]: object McdAccount 0xb4e5f0 finalized while still in-construction
Mar 20 02:49:10 kaiser .mission-contro[1810]: Custom constructor for class McdAccount returned NULL (which is invalid). Please use GInitable instead.
Mar 20 02:49:10 kaiser .mission-contro[1810]: _mcd_account_manager_setup: account idle/irc/jtojnar2 failed to instantiate
```
