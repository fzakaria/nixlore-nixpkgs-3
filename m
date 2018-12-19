From: "clefru" <clefru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam In-home-streaming has broken hardware decoding
Date: Wed, 19 Dec 2018 13:13:45 +0000
Message-ID: <52496.c448592647@nixpkgs.nixlore.dev>
In-Reply-To: <52496@nixpkgs.nixlore.dev>
References: <52496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/52496#issuecomment-448592647
X-GitHub-Login: clefru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Known issue: https://github.com/ValveSoftware/steam-for-linux/issues/5339

Failed attempts so far:
Set LD_LIBRARY_PATH to something with updated ffmpegs libs fails because steam.sh prepends .local/share/Steam/ubuntu12_32 to LD_LIBRARY_PATH giving the broken ffmpeg precedent. However, there is a steam debugger hook later than that in the steam.sh script. With a bit of trickery, I was able to do:
```
DEBUGGER=${writeScript "ld-setter.sh" ''
#!shell
export LD_LIBRARY_PATH=/path-with-ffmpeg-libs:$LD_LIBRARY_PATH
# this executes the steam binary
exec $*
''}
```
However this will make loading steamui.so unhappy with various dlopen symbol not found errors (surprisingly in quite unrelated libs). I haven't found a way yet to make the ffmpegs libs only available to the streaming_client binary.
