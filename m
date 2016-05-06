From: "expipiplus1" <expipiplus1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] A whole bunch of python packages necessary to install ROS
Date: Fri, 06 May 2016 19:41:54 +0000
Message-ID: <14798.c217540076@nixpkgs.nixlore.dev>
In-Reply-To: <14798@nixpkgs.nixlore.dev>
References: <14798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14798#issuecomment-217540076
X-GitHub-Login: expipiplus1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I didn't try the pypi mirrors.

I went into this not realizing the true nature of ROS. It's not wrong when it bills itself as an "operating system". 

As far as I can tell, the ROS engineers didn't really know how to use CMake but they did know how to use Python; the consequence of this being that although the packages ostensibly build with CMake they're actually completely dependent on the "catkin" packaging system. As I'm sure you know, packaging systems are hard to get right; catkin is as cumbersome as you would expect a mish-mash of CMake and Python to be. I found no utility in ROS which couldn't exist as a stand alone binary or library. There is no need for such a Byzantine packaging system.

The default install of ROS contains such gems as `roscp` and `rosls` which wrap `cp` and `ls` but do strange and different things in the presence of a file named `package.xml`; this is the calibre of design one deals with when one uses ROS.

I managed to extract the data I needed out of a "ROS bag" by installing ROS on a VM. I do not need to use ROS beyond that on this project. Even installing it on a VM was a chore. They've managed to make ROS so environment dependent that although it installed on Ubuntu Trusty it fails to build on Utopic or Vivid.

tl;dr: ROS is a convoluted pile of junk that I pray I've seen the last of.
