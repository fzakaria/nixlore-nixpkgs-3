From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Certain applications aren't packaged for Pantheon
Date: Sat, 23 Mar 2019 04:34:36 +0000
Message-ID: <58161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/58161
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thought I'd open this since I've received questions for certain subtle omissions.

They remain unpackaged because they're

* Non-functional.
* Have problematic functionality in NixOS.
* Unsafe / untested.

Some of these might be tracked in their organization's project [Distro-agnostic Pantheon](https://github.com/orgs/elementary/projects/46)

**Always open an issue upstream :smile:**

### switchboard-plug-locale

**Status:** Haven't tested this one for a while.

* We usually do this in NixOS configurations?
* elementary/switchboard-plug-locale/issues/76
 
### switchboard-plug-useraccounts

**Status:** We now have https://github.com/NixOS/nixpkgs/commit/9adfe4a6ac8173d3e08348e96733f8dc6d096713.

* We usually do this in NixOS configurations?
* elementary/switchboard-plug-useraccounts#92
* elementary/switchboard-plug-useraccounts#91
* TODO: Hardcode path for passwd: [here](https://github.com/elementary/switchboard-plug-useraccounts/blob/e14b9be05047949764b0cbb8cfea545aadb260d0/src/run-passwd.c#L153)
* TODO: see if these lightdm config path work: [here](https://github.com/elementary/switchboard-plug-useraccounts/blob/master/cli/GuestSessionToggle.vala#L19-L21)
* TODO: likely requires the locale plug: [here](https://github.com/elementary/switchboard-plug-useraccounts/blob/8ebc1ee5172af852f1f2a9ac6d64161618d83080/src/Views/UserSettingsView.vala#L173)

### switchboard-plug-parental-controls

**Status:** Last try is https://github.com/NixOS/nixpkgs/pull/140430.

* elementary/switchboard-plug-parental-controls/issues/55

---
GitHub: https://github.com/NixOS/nixpkgs/issues/58161
