From: "wkennington" <wkennington@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix ntrack for latest libnl release
Date: Sat, 07 Dec 2013 07:37:48 +0000
Message-ID: <1319.c30049880@nixpkgs.nixlore.dev>
In-Reply-To: <1319@nixpkgs.nixlore.dev>
References: <1319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1319#issuecomment-30049880
X-GitHub-Login: wkennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just fixed this with a proper patch. Notice that the route_obj_ops are used to create all of the rtnl_route such as the topmost_route. Therefore, by using a valid cast from rtnl_route to nl_object is a allowed if you view the libnl sources for creating the objects. By doing this, we can call the nl_object_get_id_attrs on the rtnl_route which is equivalent to the previous statement using route_obj_ops.

Unfortunately I still have no idea how to test this but at least I've constructed this patch by manually inspecting the sources to libnl and ntrack.
