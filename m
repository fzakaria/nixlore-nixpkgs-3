From: "rossabaker" <rossabaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: zoom-us: Sign In with SSO hangs on "Connecting..."
Date: Sun, 17 Nov 2019 03:47:17 +0000
Message-ID: <73532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73532
X-GitHub-Login: rossabaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
After entering the domain for Sign In with SSO and clicking "Continue", the zoom window turns white with message "Connecting...", and never finishes.  After closing and restarting zoom, the application starts back up as "Connecting..." until the `~/.zoom` directory is removed.  Sign In with SSO still doesn't work.

**To Reproduce**
Steps to reproduce the behavior:
1. Run `zoom-us`
2. Click "Sign in"
3. Click "Sign in with SSO"
4. Enter domain and click "Continue"
5. Observe "Connecting..."
6. Close zoom window.
7. Run `zoom-us`
8. Observe "Connecting..."
9. Close zoom window.
10. `rm -r ~/.zoom`
11. Run `zoom-us`
12. Back to Step 2: Sign In button is available, but won't work.

**Expected behavior**
After step 4, a browser should launch to complete the single sign in.

**Additional context**
`embeddedBrowserForSSOLogin` in ~/.config/zoomus.conf defaults to `true`. The behavior is unchanged if I set this variable to false and relaunch.  `xdg-open` is never called.

`embeddedBrowserForFacebookLogin` and `embeddedBrowserForGoogleLogin` both default to false.  When clicked, the Facebook and Google signins invoke `xdg-open http://`, resulting in an empty browser window.  When those variables are set to true, `xdg-open` is not invoked, and the zoom window closes without presenting a browser.  The application remains open and the tray is responsive, but there is no signin.  The workaround in #69352 does not work for me.

All three login methods work on Debian Stable.

**Metadata**

```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.3.8, NixOS, 20.03.git.c1966522d7d (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.1`
 - channels(root): `""`
 - nixpkgs: `/nix/store/4pir570j86g0byq1pchcgfh845gigihx-nixpkgs`
```

My `nixpkgs` is pinned to c1966522d7d5fa54db068140d212cba18731dd98.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/73532
