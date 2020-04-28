From: "neirenoir" <neirenoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [steam] Steam Remote Play Together no longer works; libtier0_s.so missing
Date: Tue, 28 Apr 2020 21:11:38 +0000
Message-ID: <86257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86257
X-GitHub-Login: neirenoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Steam Remote Play no longer works. The client never manages to start, and instead prompts a "The streaming client exited unexpectedly (2)" message.

**To Reproduce**
Steps to reproduce the behavior:
1. Open Steam
2. Be invited by a friend to play Steam Remote Play Together.
3. Accept invitation.

**Additional context**
I get the following line in the console logs shortly before the client crashes. It complains about a missing `libtier0_s.so`, but said library is present in the `ubuntu12_32` folder.
```
/home/localuser/local/share/Steam/ubuntu12_32/streaming_client: error while loading shared libraries: libtier0_s.so: cannot open shared object file: No such file or directory
```
I haven't managed to find information on that library by searching the web, other than many games and the Steam client itself seem to fail when it is not found. I also tried using `steam --reset`, but it did not work.

**Notify maintainers**

@jagajaga @abbradar @hrdinka

---
GitHub: https://github.com/NixOS/nixpkgs/issues/86257
