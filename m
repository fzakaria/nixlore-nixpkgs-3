From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Slack URL handler
Date: Mon, 20 Jan 2020 19:17:04 +0000
Message-ID: <18791.c576400722@nixpkgs.nixlore.dev>
In-Reply-To: <18791@nixpkgs.nixlore.dev>
References: <18791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18791#issuecomment-576400722
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reopening; this is still not working with the Slack app and Firefox on NixOS 19.09.

* When I install and start the Slack app, it shows the `Sign In` button.
* Clicking it opens Firefox.
* I enter my workspace name and it redirects to a page showing this:

![image](https://user-images.githubusercontent.com/399535/72751807-e29e3480-3bc0-11ea-920e-2c43e773a5aa.png)

> **Signing you in to Slack...** -- You will be redirected in a few moments.

The Slack app does not open though.

Clicking the **App didn't open? Try again** link, I get this:

![image](https://user-images.githubusercontent.com/399535/72751956-445e9e80-3bc1-11ea-9047-e6c7f405bc8b.png)

> The address wasn’t understood

with `slack://T0AEDEVFX/magic-login/91...` in the Firefox URL bar.

**Copying this URL into the clipboard, and re-focusing the Slack app then suddenly signs me in.**

---

Trying the same thing again, at the time I click the **App didn't open? Try again** link, I now get a different page, not a Firefox "The address wasn’t understood" error:

![image](https://user-images.githubusercontent.com/399535/72752045-81c32c00-3bc1-11ea-943e-53792239e7a6.png)

> It looks like your browser didn't redirect you back to the Slack app.
>
> To finish signing in, copy your sign-in key below and open the Slack desktop app.
>
> No need to paste the sign-in key anywhere — you'll be automatically signed in when you open the Slack app.

This explains why copy-pasting the link into the clipboard worked last time -- apparently the app watches the clipboard.

---

**I'm reopening this bug because the `slack://` URL should have made Firefox `xdg-open` it, when it didn't.

Running `xdg-open` manually on the URL seems to work, so at least that part seems to have improved since this issue was filed. We just have to fix Firefox calling `xdg-open`. Anybody have an idea how to do that?
