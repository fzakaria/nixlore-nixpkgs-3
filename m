From: "VShell" <VShell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Firefox and Chromium "set as default" not including wrapper
Date: Thu, 02 Oct 2014 15:58:21 +0000
Message-ID: <4370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4370
X-GitHub-Login: VShell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When "set as default browser" is clicked from within Firefox, it places a custom .desktop file in ~/.local/share/applications, and points to this from mimeapps.list in the same directory. This file launches Firefox without the wrapper when it's opened using xdg-open. The result is that if xdg-open is used when no Firefox window exists, it will be opened without environment variables set correctly, and without plugins.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/4370
