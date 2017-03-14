From: "SuzanneSoy" <SuzanneSoy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: wiki: PulseAudio
Date: Tue, 14 Mar 2017 09:47:29 +0000
Message-ID: <23883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23883
X-GitHub-Login: SuzanneSoy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://nixos.org/wiki/PulseAudio

Things to change while migrating (I don't have permission to update them directly on the old wiki):
* In the `MPlayer` section, the first block of code should be
     ```
     cat > ~/.nix-defexpr/mplayer.nix <<EOF
     …
     EOF
     ```
  instead of the current syntax (which fails at least on ZSH, since it expects `EOF` alone on its line, and probably fails on bash too)
     ```
     cat <<EOF
     …
     EOF > ~/.nix-defexpr/mplayer.nix
     ```
* Still in the `MPlayer` section, `nix-env -iA mplayer` should be changed to `nix-env -f '<nixpkgs>' -iA mplayer`, otherwise one gets `error: attribute ‘MPlayer’ missing, at /home/me/.nix-defexpr/mplayer.nix:4:3`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/23883
