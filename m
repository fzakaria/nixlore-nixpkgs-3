From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/7] Implement standardized "use flags" for Nixpkgs
Date: Thu, 26 Apr 2018 22:58:19 +0000
Message-ID: <39580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39580
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is something I worked up. I'm interested whether people think this is a good way to go. It basically uses the "overlay" system to implement standardized config options in Nixpkgs. To use them in your packages, you must have an argument with the same name as one of the standardized options. For example,

```
{ stdenv, pkgconfig, fetchurl
, withPulseAudio, libpulseaudio
, withAlsa, alsaLib
}:
```

withPulseAudio and withAlsa will automatically be set to the appropriate value for your platform. You can override it by setting the config "withPulseAudio" or "withAlsa" to true.

```
nix-build -A foo --arg config '{ withPulseAudio = false; }'
```

This is basically what was discussed in #12877. The new overlay system makes this extremely straightforward. For this to work well, people need to be aware of it and use it where appropriate. I want to generate some documentation to go with this.

Are there other options that should be included?

---
GitHub: https://github.com/NixOS/nixpkgs/pull/39580
base-commit: 6ca343103bb8f6a32db5c63c122aad72e0ecbe40
