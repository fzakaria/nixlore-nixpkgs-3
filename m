From: "al1h3n" <al1h3n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Update_Request:_dorion_6.3.12_=E2=86=92_7.1.0?=
Date: Wed, 23 Dec 2026 03:34:03 +0000
Message-ID: <606258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/606258
X-GitHub-Login: al1h3n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

Please select a version.

### Package name

dorion

### Upstream version

7.1.0

### Nixpkgs version

6.3.12

### Changelog

The Linux CEF Update  This release introduces the CEF engine for Linux only. There are other smaller changes for you Windows/Mac folk below. What changed?      Linux now bundles a CEF runtime ("gasp! but that goes against the philosophy of Dorion!" yes I know, see below)     Linux now has full voice support     Linux now has full screenshare support     Linux now doesn't suck to use Dorion on  Why?  So you might be wondering: if Dorion is all about saving space, why bundle an entire Chromium runtime with it on Linux? Isn't this something you've been explicitly against?  The answer to the second question is "yes, but". What Dorion is really about, is trade-offs. Dorion strips what it can, uses whatever built-ins (ie. the system's webview) it can, and makes up for the gaps where it can. Ideally, this is done in a way where, with a little extra effort, the gaps are filled in a way that makes everyone happy, and fits in-line with the loose, vague philosophy I have towards Dorion. This is why it uses system webviews while also coming with extras like rsRPC.  The problem is, Linux support was all stripping without any of the gap-filling. Voice and video simply didn't work ever, and that never sat right with me. Of course, I could wait for WebkitGTK or Servo to get better, but that will not happen anytime soon, so that would leave most users stuck on this lesser version of Dorion for years to come. That felt stupid, so unfortunately I had to once again make a tradeoff and fill a gap, just the other way around this time.  There are a couple hopes I have for the future, however:      CEF wants to add shared installation support, meaning all CEF apps could share a runtime. This is great because its exactly how Linux worked in the past, WebkitGTK was a shared installation.     Should WebkitGTK or Servo or Ladybird or whatever vibecoded engine of the week ever get to the place it needs to for Dorion, I'm more than happy to switch it out again  For now, I hope you understand that this kinda had to be done if Dorion was going to be worth using as an actual client on Linux, rather than a laggy, text-only, slightly inconsistent mess. It's one thing to install it, say "wow, how small!", and then uninstall it 20 minutes later because it didn't do what you wanted. It's another to... well, have it do what you want. I value the second one a bit more. 685686690-a5266a4d-b83c-4f86-b201-4ae1411157c5 There are many cases of this ^ LMAO Other Changes      Add proper custom MacOS title bar support     Fix system audio when streaming on Windows     Other misc. fixes and tweaks

### Additional context

_No response_

### Notify maintainers



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this package update does not yet exist in an [open pull request](https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+is%3Apr+label%3A%228.has%3A+package+%28update%29%22) or in [Nixpkgs Unstable](https://search.nixos.org/packages?channel=unstable).
- [x] I assert that this is not a [duplicate of any known issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%229.needs%3A+package+%28update%29%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/606258
