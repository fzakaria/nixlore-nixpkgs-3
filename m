From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireshark: Add Darwin support
Date: Thu, 01 Mar 2018 14:05:20 +0000
Message-ID: <36162.rc171566826@nixpkgs.nixlore.dev>
In-Reply-To: <36162.rc171566169@nixpkgs.nixlore.dev>
References: <36162@nixpkgs.nixlore.dev> <36162.rc171566169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36162#discussion_r171566826
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/sniffers/wireshark/cmake.patch b/pkgs/applications/networking/sniffers/wireshark/cmake.patch
> @@ -0,0 +1,19 @@
> +--- a/CMakeLists.txt
> ++++ b/CMakeLists.txt
> +@@ -19,6 +19,7 @@
> + # Foundation, Inc., 51 Franklin Street, Fifth Floor, Boston, MA 02110-1301 USA.
> + #
> + 
> ++cmake_minimum_required(VERSION 3.7)

the problem here is that the minimum version must be defined before `project`. Otherwise it complains about clang.
