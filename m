From: "ben0x539" <ben0x539@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: evolution doesn't work
Date: Sun, 13 Mar 2016 22:29:45 +0000
Message-ID: <12756.c196069816@nixpkgs.nixlore.dev>
In-Reply-To: <12756@nixpkgs.nixlore.dev>
References: <12756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12756#issuecomment-196069816
X-GitHub-Login: ben0x539
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If I run evolution with `GIO_EXTRA_MODULES={glib_networking}/lib/gio/modules` set and `evolution-data-server` in profile, evolution gets my accounts and is able to connect.

---

gnome-keyring is apparently also needed. Without gnome-keyring in my profile, evolution prompts me for a password rather often, like a dozen times in a row on startup and then once per connection, or something. I'm not checkboxing "Add this password to your keyring", but the expected behavior is that evolution only prompts me once per start.

Terminal output:

```
(evolution:30086): e-data-server-ui-WARNING **: credentials_prompter_store_credentials_cb: Failed to store source credentials: The name org.freedesktop.secrets was not provided by any .service files
** Message: Remote error from secret service: org.freedesktop.DBus.Error.ServiceUnknown: The name org.freedesktop.secrets was not provided by any .service files
```

---

Apparently we also need the gio modules from dconf for evolution to remember its window size across restarts, the default window is rather tiny.

---

On the Contacts view:

> Unable to open address book 'Personal'
> This address book cannot be opened.  Please check that the path $HOME/.local/share/evolution/addressbook/system-address-book exists and that permissions are set to access it.
> 
> Detailed error message: Unable to connect to 'Personal': The name org.gnome.evolution.dataserver.AddressBook9 was not provided by any .service files

Stderr:

```
(evolution:14811): evolution-util-WARNING **: name_selector_get_client_cb: Unable to connect to 'Personal': The name org.gnome.evolution.dataserver.AddressBook9 was not provided by any .service files
```

---

Also, in the Calendar view:

> Failed to open calendar 'Contacts : Birthdays & Anniversaries'
> Unable to connect to 'Birthdays & Anniversaries': The name org.gnome.evolution.dataserver.Calendar7 was not provided by any .service files

---

Also, this line shows up a whole lot on stderr:

```
(evolution:16370): dconf-WARNING **: failed to commit changes to dconf: GDBus.Error:org.freedesktop.DBus.Error.ServiceUnknown: The name ca.desrt.dconf was not provided by any .service files
```

---

Would it be appropriate to have evolution unconditionally propagate evolution-data-server and gnome-keyring? Propagating the entire output of evolution-data-server seems really coarse, but I'm not sure if there's a middle ground.
