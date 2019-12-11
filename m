From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/displayManager: introduce defaultSession
Date: Wed, 11 Dec 2019 10:28:10 +0000
Message-ID: <53843.c564478552@nixpkgs.nixlore.dev>
In-Reply-To: <53843@nixpkgs.nixlore.dev>
References: <53843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53843#issuecomment-564478552
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> defaultSession means which session to select if none has.

Yeah, that's a good point. There's basically two use cases we're interested in:
1. auto login session which should ideally be static
2. first time default session

So, we could introduce another option for auto-login, though I imagine auto-login is what most users care about, and the default session is already mostly used for that. For simplicity I think we could use the defaultSession for both tbh. If so, the description should be updated to make that clear.

It seems like this is what upstream supports:

<table cellspacing="0" cellpadding="6" rules="groups">

<colgroup>
<col  class="org-left" />

<col  class="org-left" />

<col  class="org-left" />

<col  class="org-left" />
</colgroup>
<thead>
<tr>
<th scope="col" class="org-left">&#xa0;</th>
<th scope="col" class="org-left">GDM</th>
<th scope="col" class="org-left">SDDM</th>
<th scope="col" class="org-left">LightDM</th>
</tr>
</thead>

<tbody>
<tr>
<td class="org-left">auto-login</td>
<td class="org-left">&#xa0;</td>
<td class="org-left">✓</td>
<td class="org-left">✓</td>
</tr>

<tr>
<td class="org-left">first time use</td>
<td class="org-left">&#xa0;</td>
<td class="org-left">&#xa0;</td>
<td class="org-left">✓</td>
</tr>
</tbody>
</table>

For GDM we should probably make the session script only set the session if auto-login is used, or if the session is unset in accounts service (though that's somewhat orthogonal to this PR).
