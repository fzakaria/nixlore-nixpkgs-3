From: "sanddorn" <sanddorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: citrix-workspace: PrimaryAuthManager segfaults on Wayland when opening the web login window
Date: Sat, 02 Jan 2027 12:24:31 +0000
Message-ID: <610528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/610528
X-GitHub-Login: sanddorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (27.05)

### Describe the bug

On a Wayland session, `selfservice` cannot log in to a store that uses
web-based (SAML) authentication. `PrimaryAuthManager` segfaults as soon as it
tries to open the embedded WebKit login window. No login window appears, and
the client retries every ~10 seconds, crashing each time.

Running the client with `GDK_BACKEND=x11` fixes it.

The package already pins `wfica` to X11 (`GDK_BACKEND` and `EGL_PLATFORM`, see
#540102), but the other wrapped programs are not pinned.

### Steps to reproduce

1. Use a Wayland session (here: niri with xwayland-satellite), with
   `GDK_BACKEND` unset.
2. Start `selfservice` and add a NetScaler Gateway store that requires
   web-based/SAML login.
3. The login window never appears, and the journal shows the segfault.



### Minimal reproducer

```nix

```

### Expected behaviour

The login window opens and authentication can proceed.


### Screenshots

_No response_

### Relevant log output

```console
Kernel:


.PrimaryAuthMan[576862]: segfault at 0 ip 0000000000000000 sp 00007d588c7564d8 error 14


End of `~/.ICAClient/logs/PrimaryAuthManager-*.log`:


CLinuxBackgroundDialog::ShowDialogAndWaitForInput
const char** CLinuxUIDialog::ShowWebview(const string&, const string&)
{


Calling the same function from `UIDialogLibWebKit3.so`
(`UIDialogDisplayWebviewWithCookiesJson`) in a small test harness gives this
on Wayland, directly followed by a segfault at address 0:


Gdk-CRITICAL **: gdk_x11_window_get_xid: assertion 'GDK_IS_X11_WINDOW (window)' failed


With `GDK_BACKEND=x11`, neither the assertion nor the segfault occurs in the
harness.
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.4.0, NixOS, 27.05 (Axolotl), 27.05.20261226.08188e7`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.35.6+1`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/g0d5ssnzkmilzbgshczxfd94vfh7cpza-source`

### Notify maintainers



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/610528
