From: "fusion809" <fusion809@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Matplotlib 2.2.3 fails to launch a plot window, under SageMath 8.4
Date: Fri, 23 Nov 2018 16:24:15 +0000
Message-ID: <50959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50959
X-GitHub-Login: fusion809
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Under SageMath 8.4 (@timokau) I have noticed that my plots in Matplotlib are failing to launch. Here is what I am running in SageMath (doesn't seem to matter if I run it in the notebook interface, or from the command-line):
```bash
x,y,z=var('x,y,z')

# Next we define the parameters
sigma=10
rho=28
beta=8/3

# The Lorenz equations
lorenz=[sigma*(y-x),x*(rho-z)-y,x*y-beta*z]

# Time and initial conditions
N=250000
tmax=250
h=tmax/N
t=srange(0,tmax+h,h)
ics=[0,1,1]
sol=desolve_odeint(lorenz,ics,t,[x,y,z],rtol=1e-13,atol=1e-14)
X=sol[:,0]
Y=sol[:,1]
Z=sol[:,2]

# Plot the result
from mpl_toolkits.mplot3d import axes3d
from matplotlib import pyplot as plt
# Call the plot function if you want to plot the data
fig = plt.figure()
ax = fig.gca(projection='3d')
ax.plot(X, Y, Z, lw=0.5)
ax.set_xlabel("X Axis")
ax.set_ylabel("Y Axis")
ax.set_zlabel("Z Axis")
ax.set_title("Lorenz Attractor")

plt.show()
```
and while the output I see at the command-line:
```bash
[<mpl_toolkits.mplot3d.art3d.Line3D object at 0x7fe017d18e90>]
Text(0.5,0,'X Axis')
Text(0.5,0,'Y Axis')
Text(0.5,0,'Z Axis')
Text(0.5,0.92,'Lorenz Attractor')
```
matches what I see when SageMath is running properly, no plot window appears. When I run SageMath 8.4 from its official Ubuntu 18.04 tarball, I do not experience this issue on openSUSE Tumbleweed (oddly this tarball works fine on Tumbleweed). The plot window appears, and shows the expected Lorenz attractor in 3D wireframe format:

![screenshot_20181124_022704](https://user-images.githubusercontent.com/4717341/48953132-84f86300-ef90-11e8-92ee-cda215cd8c37.png)

### Steps to reproduce
On openSUSE Tumbleweed install Matplotlib 2.2.3 on Python 2.7 and SageMath 8.4 with:
```bash
nix-env -i python2.7-matplotlib-2.2.3 sage-8.4
```
(after installing Nix with the installer script at https://nixos.org/nix/install and setting up PATH to point to $HOME/.nix-profile/bin), then run:
```bash
sage
```
and under SageMath, either its notebook interface (started by running `notebook()` in the prompt that starts after running `sage`) or right at the `sage: ` prompt, run:
```bash
x,y,z=var('x,y,z')

# Next we define the parameters
sigma=10
rho=28
beta=8/3

# The Lorenz equations
lorenz=[sigma*(y-x),x*(rho-z)-y,x*y-beta*z]

# Time and initial conditions
N=250000
tmax=250
h=tmax/N
t=srange(0,tmax+h,h)
ics=[0,1,1]
sol=desolve_odeint(lorenz,ics,t,[x,y,z],rtol=1e-13,atol=1e-14)
X=sol[:,0]
Y=sol[:,1]
Z=sol[:,2]

# Plot the result
from mpl_toolkits.mplot3d import axes3d
from matplotlib import pyplot as plt
# Call the plot function if you want to plot the data
fig = plt.figure()
ax = fig.gca(projection='3d')
ax.plot(X, Y, Z, lw=0.5)
ax.set_xlabel("X Axis")
ax.set_ylabel("Y Axis")
ax.set_zlabel("Z Axis")
ax.set_title("Lorenz Attractor")

plt.show()
```
## Technical details
```bash
$ nix-shell -p nix-info --run "nix-info -m"
these paths will be fetched (0.51 MiB download, 2.48 MiB unpacked):
  /nix/store/06ix6l8hb9962x5y90hv9lhvd22v0ra2-nix-info
  /nix/store/1hmvnxp69a6x27cw0c9c8jnhjfcssbxh-bash-interactive-4.4-p23-dev
  /nix/store/9qh104j8iwlq7gm2g8gybmrg04ym3770-bash-interactive-4.4-p23-doc
  /nix/store/b8avbljnbsdwpxb3vrya9gflbrsyjjf5-bash-interactive-4.4-p23-info
  /nix/store/v0mj4rw355qvih4pxp6nihhz7g4w0k92-bash-interactive-4.4-p23-man
copying path '/nix/store/9qh104j8iwlq7gm2g8gybmrg04ym3770-bash-interactive-4.4-p23-doc' from 'https://cache.nixos.org'...
copying path '/nix/store/1hmvnxp69a6x27cw0c9c8jnhjfcssbxh-bash-interactive-4.4-p23-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/b8avbljnbsdwpxb3vrya9gflbrsyjjf5-bash-interactive-4.4-p23-info' from 'https://cache.nixos.org'...
copying path '/nix/store/v0mj4rw355qvih4pxp6nihhz7g4w0k92-bash-interactive-4.4-p23-man' from 'https://cache.nixos.org'...
copying path '/nix/store/06ix6l8hb9962x5y90hv9lhvd22v0ra2-nix-info' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.2-1-default, openSUSE Tumbleweed, noversion`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.1.3`
 - channels(fusion809): `"nixpkgs-19.03pre159739.3ae0407d3c9"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/fusion809/channels/nixpkgs`
```
Thanks for your time,
Brenton

---
GitHub: https://github.com/NixOS/nixpkgs/issues/50959
