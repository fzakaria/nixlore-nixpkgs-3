From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mdmonitor service in 19.09 is misconfigured and fails to start
Date: Thu, 16 Apr 2020 16:07:02 +0000
Message-ID: <72394.c614745878@nixpkgs.nixlore.dev>
In-Reply-To: <72394@nixpkgs.nixlore.dev>
References: <72394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72394#issuecomment-614745878
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On 18:54 15.04.20, Niklas Hambüchen wrote:
> I agree the unit file should be removed for now. It fails out of the
> box and terminate, thus does not even run.

I am not sure if removing it is a net-win. It surely remove the pressure
for anyone to look into it. We can't reasonably detect it from the NixOS
configuration if such a device exists. They are usually automatically
assembled and then just exist as yet another disk in /dev/mapper.

The way it currentl is handled is being spawned through udev whenevver a
device is found that "needs" monitoring.

Having defaults that just work would make a lot of sense to me. My ideal
solution (if I had a wish) would be having local mail delivery to root
and just set that as default for the service. The service would still
only be started through udev.


That all being said I've just deactivated the unit via:
> systemd.units."mdmonitor.service".enable = false;
