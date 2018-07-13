From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: heavy screen flickering in recording
Date: Fri, 13 Jul 2018 01:14:23 +0000
Message-ID: <43434.c404696306@nixpkgs.nixlore.dev>
In-Reply-To: <43434@nixpkgs.nixlore.dev>
References: <43434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43434#issuecomment-404696306
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK. I'm not sure that perfect recording of hardware-accelerated OpenGL compositor is at all possible, unless you can pause it when it swaps buffers to capture the video memory. (I guess that simplescreenrecorder in OpenGL mode does this.) X11-based video capturing can only work reliably when the X server is responsible for the complete picture. This issue is not specific to Linux: https://stackoverflow.com/questions/3486729/opengl-d3d-how-do-i-get-a-screen-grab-of-a-game-running-full-screen-in-windows#3513450
