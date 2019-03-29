From: "zetok" <zetok@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libreoffice-6.1.5.2 is broken (fails to open any files)
Date: Fri, 29 Mar 2019 17:32:59 +0000
Message-ID: <57957.c478085010@nixpkgs.nixlore.dev>
In-Reply-To: <57957@nixpkgs.nixlore.dev>
References: <57957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57957#issuecomment-478085010
X-GitHub-Login: zetok
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've just noticed that there's a message when LO fails to open a file via GUI:

```
(soffice:32088): GLib-GObject-CRITICAL **: 17:04:27.535: g_object_get_data: assertion 'G_IS_OBJECT (object)' failed
```

The error doesn't occur with `LANG=C` on a new user. It also occurs every time on a normal user regardless of the `LANG` variable.

---

Actually, there seem to be 2 issues here: one where LO fails to convert a file via CLI, and one where LO fails to open a file via GUI. Since neither of those worked, I thought that it was the same issue, but I've just found out that even though `export LANG=C` fixes converting, the GUI still doesn't work with it set on a user I want it to work.

`no` – LO doesn't open the file
`yes` – LO opens the file

- `LANG=en_GB.UTF-8`:
  - normal user:
    - CLI: no
    - GUI: no
  - new user:
    - CLI: no
    - GUI: no
- `LANG=C`:
  - normal user:
    - CLI: yes
    - GUI: **no**
  - new user:
    - CLI: yes
    - GUI: **yes**

---

I've tried to unset quite a few env variables on normal user, but it didn't seem to make any difference.
